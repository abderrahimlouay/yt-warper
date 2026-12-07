package io.github.abderrahimlouay.yt_warper

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.net.Uri
import android.os.BatteryManager
import android.os.Build
import android.os.PowerManager
import android.provider.OpenableColumns
import com.google.ai.edge.litertlm.Backend
import com.google.ai.edge.litertlm.Content
import com.google.ai.edge.litertlm.Contents
import com.google.ai.edge.litertlm.ConversationConfig
import com.google.ai.edge.litertlm.EmbeddingEngine
import com.google.ai.edge.litertlm.EmbeddingEngineConfig
import com.google.ai.edge.litertlm.EmbeddingOptions
import com.google.ai.edge.litertlm.Engine
import com.google.ai.edge.litertlm.EngineConfig
import com.google.ai.edge.litertlm.InputData
import com.google.ai.edge.litertlm.ModelInfo
import com.google.ai.edge.litertlm.ResponseFormat
import com.google.ai.edge.litertlm.SamplerConfig
import com.google.ai.edge.litertlm.ThinkingConfig
import java.io.File
import java.io.FileOutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.security.MessageDigest

/**
 * On-device inference host for LiteRT-LM embedding models and small LLMs
 * (docs/LOCAL_AI_EVALUATION.md §5, §11, ADR-009, ADR-018). One model is
 * loaded at a time. Everything runs locally; the
 * process has no network permission. Model files are user-imported into
 * app-private storage (ADR-010) and treated as untrusted.
 */
object InferenceHost {
    private const val MAX_MODEL_BYTES = 4L * 1024 * 1024 * 1024
    private const val LLM_MAX_TOKENS = 2048
    private const val MAX_OUTPUT_TOKENS = 512
    private var engine: EmbeddingEngine? = null
    private var llm: Engine? = null
    private var llmThinking = false
    private var loadedPath: String? = null

    class Failure(val code: String, message: String) : Exception(message)

    fun modelsDir(context: Context) = File(context.filesDir, "models").apply { mkdirs() }

    /** Device facts that decide which AI tiers are offered (LOCAL_AI_EVALUATION §9). */
    fun capabilities(context: Context): Map<String, Any?> {
        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
        val mem = ActivityManager.MemoryInfo().also { am.getMemoryInfo(it) }
        val abis = Build.SUPPORTED_64_BIT_ABIS.toList()
        return mapOf(
            "apiLevel" to Build.VERSION.SDK_INT,
            "abis" to Build.SUPPORTED_ABIS.toList(),
            // LiteRT-LM 0.20.1 ships arm64-v8a and x86_64 only.
            "runtimeSupported" to (abis.contains("arm64-v8a") || abis.contains("x86_64")),
            "totalRamMb" to mem.totalMem / (1024 * 1024),
            "availableRamMb" to mem.availMem / (1024 * 1024),
            "freeStorageMb" to modelsDir(context).usableSpace / (1024 * 1024),
        )
    }

    /** Battery and thermal state for resource-aware scheduling. */
    fun systemState(context: Context): Map<String, Any?> {
        val battery = context.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val level = battery?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = battery?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        val plugged = (battery?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0) != 0
        val thermal = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            (context.getSystemService(Context.POWER_SERVICE) as PowerManager).currentThermalStatus
        } else {
            0
        }
        return mapOf(
            "batteryPercent" to if (level >= 0 && scale > 0) level * 100 / scale else -1,
            "charging" to plugged,
            "thermalStatus" to thermal,
        )
    }

    /**
     * Copies a picked model file into app-private storage, computing SHA-256
     * while copying. Never reads the model in place from shared storage.
     */
    fun importModel(context: Context, uri: Uri): Map<String, Any?> {
        var displayName = "model.litertlm"
        var declaredSize: Long? = null
        context.contentResolver.query(
            uri,
            arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
            null,
            null,
            null,
        )?.use { c ->
            if (c.moveToFirst()) {
                val n = c.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                val s = c.getColumnIndex(OpenableColumns.SIZE)
                if (n >= 0 && !c.isNull(n)) displayName = c.getString(n)
                if (s >= 0 && !c.isNull(s)) declaredSize = c.getLong(s)
            }
        }
        if (!displayName.lowercase().endsWith(".litertlm")) {
            throw Failure("unsupported_format", "Only .litertlm model files are supported")
        }
        val dir = modelsDir(context)
        val size = declaredSize
        if (size != null && size > dir.usableSpace - 64L * 1024 * 1024) {
            throw Failure("storage_full", "Not enough free storage for this model")
        }
        // Fixed, sanitised file name; the user's file name is only displayed.
        val target = File(dir, "model-${System.currentTimeMillis()}.litertlm")
        val digest = MessageDigest.getInstance("SHA-256")
        var copied = 0L
        try {
            val input = context.contentResolver.openInputStream(uri)
                ?: throw Failure("read_failed", "Could not open the file")
            input.use { inp ->
                FileOutputStream(target).use { out ->
                    val buf = ByteArray(1 shl 16)
                    while (true) {
                        val n = inp.read(buf)
                        if (n < 0) break
                        copied += n
                        if (copied > MAX_MODEL_BYTES) {
                            throw Failure("too_large", "The model file is too large")
                        }
                        digest.update(buf, 0, n)
                        out.write(buf, 0, n)
                    }
                }
            }
        } catch (e: Failure) {
            target.delete()
            throw e
        } catch (e: java.io.IOException) {
            target.delete()
            throw Failure(
                if (dir.usableSpace < 64L * 1024 * 1024) "storage_full" else "read_failed",
                "The model file could not be copied",
            )
        }
        return mapOf(
            "path" to target.path,
            "displayName" to displayName,
            "sizeBytes" to copied,
            "sha256" to digest.digest().joinToString("") { "%02x".format(it) },
        )
    }

    private fun requireInModels(context: Context, path: String): File {
        val file = File(path)
        if (!file.canonicalPath.startsWith(modelsDir(context).canonicalPath + File.separator)) {
            throw Failure("invalid_path", "Model files must be inside app storage")
        }
        return file
    }

    /**
     * Reads the model type from the file's own metadata: "llm", "embedding"
     * or "unknown". Never trusts the file name.
     */
    @Synchronized
    fun modelKind(context: Context, path: String): String {
        val file = requireInModels(context, path)
        if (!file.isFile) throw Failure("missing_file", "The model file is missing")
        return try {
            ModelInfo.from(file.path).use { info ->
                when (info) {
                    is ModelInfo.Llm -> "llm"
                    is ModelInfo.Embedding -> "embedding"
                    else -> "unknown"
                }
            }
        } catch (e: UnsatisfiedLinkError) {
            throw Failure("runtime_unavailable", "The AI runtime is not available on this device")
        } catch (e: Exception) {
            "unknown"
        }
    }

    @Synchronized
    fun load(context: Context, path: String, kind: String): Map<String, Any?> {
        val file = requireInModels(context, path)
        if (!file.isFile) throw Failure("missing_file", "The model file is missing")
        if (loadedPath == path && (engine != null || llm != null)) return mapOf("loadMs" to 0L)
        unload()
        val start = System.nanoTime()
        try {
            if (kind == "llm") {
                llmThinking = try {
                    ModelInfo.from(file.path).use { (it as? ModelInfo.Llm)?.supportsThinking() ?: false }
                } catch (e: Exception) {
                    false
                }
                val e = Engine(
                    EngineConfig(
                        modelPath = file.path,
                        backend = Backend.CPU(),
                        maxNumTokens = LLM_MAX_TOKENS,
                        cacheDir = context.cacheDir.path,
                    ),
                )
                e.initialize()
                llm = e
            } else {
                val e = EmbeddingEngine(
                    EmbeddingEngineConfig(
                        modelPath = file.path,
                        backend = Backend.CPU(),
                        cacheDir = context.cacheDir.path,
                    ),
                )
                e.initialize()
                engine = e
            }
            loadedPath = path
        } catch (e: UnsatisfiedLinkError) {
            throw Failure("runtime_unavailable", "The AI runtime is not available on this device")
        } catch (e: OutOfMemoryError) {
            throw Failure("out_of_memory", "Not enough memory to load the model")
        } catch (e: Exception) {
            throw Failure("load_failed", "The model could not be loaded")
        }
        return mapOf("loadMs" to (System.nanoTime() - start) / 1_000_000)
    }

    /**
     * Embeds [texts] and returns normalised float32 vectors, little-endian,
     * concatenated, with [outputSize] dimensions each (Matryoshka truncation
     * done by the runtime).
     */
    @Synchronized
    fun embed(texts: List<String>, outputSize: Int): Map<String, Any?> {
        val e = engine ?: throw Failure("not_loaded", "No model is loaded")
        val responses = try {
            e.computeEmbeddingBatch(
                texts.map { listOf(InputData.Text(it)) },
                EmbeddingOptions(normalize = true, outputSize = outputSize),
            )
        } catch (t: OutOfMemoryError) {
            throw Failure("out_of_memory", "Not enough memory")
        } catch (t: Exception) {
            throw Failure("inference_failed", "The model could not process the input")
        }
        val dims = responses.firstOrNull()?.embedding?.size ?: 0
        val buffer = ByteBuffer.allocate(responses.size * dims * 4).order(ByteOrder.LITTLE_ENDIAN)
        for (r in responses) {
            val v = r.embedding
            if (v.size != dims) throw Failure("inference_failed", "Inconsistent output size")
            for (x in v) buffer.putFloat(x)
        }
        return mapOf("dims" to dims, "count" to responses.size, "data" to buffer.array())
    }

    /**
     * One greedy, stateless generation: a fresh conversation with [system]
     * as its instruction and [prompt] as the only user message. With a
     * [schema], output is constrained to it when the runtime accepts the
     * schema; otherwise the call is repeated unconstrained. The returned
     * text is untrusted and validated in Dart; it is never logged.
     */
    @Synchronized
    fun generate(system: String, prompt: String, schema: String?, maxOutputTokens: Int): Map<String, Any?> {
        val e = llm ?: throw Failure("not_loaded", "No model is loaded")
        val limit = maxOutputTokens.coerceIn(16, MAX_OUTPUT_TOKENS)
        val start = System.nanoTime()
        fun run(constrained: Boolean): String {
            val config = ConversationConfig(
                systemInstruction = Contents.of(system),
                samplerConfig = SamplerConfig(topK = 1, topP = 1.0, temperature = 1.0, seed = 0),
                maxOutputToken = limit,
                thinkingConfig = if (llmThinking) ThinkingConfig(false) else null,
                enableResponseFormat = constrained,
            )
            return e.createConversation(config).use { conv ->
                val reply = conv.sendMessage(
                    prompt,
                    responseFormat = if (constrained) ResponseFormat.json(schema!!) else null,
                )
                reply.contents.contents.filterIsInstance<Content.Text>().joinToString("") { it.text }
            }
        }
        var constrained = schema != null
        val text = try {
            try {
                run(constrained)
            } catch (t: Exception) {
                if (!constrained) throw t
                constrained = false
                run(false)
            }
        } catch (t: OutOfMemoryError) {
            throw Failure("out_of_memory", "Not enough memory")
        } catch (t: Exception) {
            throw Failure("inference_failed", "The model could not process the input")
        }
        return mapOf(
            "text" to text,
            "constrained" to constrained,
            "ms" to (System.nanoTime() - start) / 1_000_000,
        )
    }

    @Synchronized
    fun unload() {
        try {
            engine?.close()
        } catch (_: Exception) {
        }
        try {
            llm?.close()
        } catch (_: Exception) {
        }
        engine = null
        llm = null
        loadedPath = null
    }

    fun deleteModel(context: Context, path: String): Boolean {
        val file = requireInModels(context, path)
        if (loadedPath == path) unload()
        return file.delete()
    }
}
