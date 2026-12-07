package io.github.abderrahimlouay.yt_warper

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    private val io = Executors.newSingleThreadExecutor()
    private val inference = Executors.newSingleThreadExecutor()
    private var pendingModelPick: MethodChannel.Result? = null
    private val main = Handler(Looper.getMainLooper())
    private var pendingPick: MethodChannel.Result? = null
    private var pendingExport: Pair<MethodChannel.Result, File>? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        MethodChannel(messenger, PRIVACY_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getPrivacyStatus" -> result.success(privacyStatus())
                // True only for screen readers (TalkBack), unlike Flutter's
                // accessibleNavigation, which any accessibility service sets.
                "isTouchExplorationEnabled" -> result.success(
                    (getSystemService(ACCESSIBILITY_SERVICE) as android.view.accessibility.AccessibilityManager)
                        .isTouchExplorationEnabled,
                )
                else -> result.notImplemented()
            }
        }
        MethodChannel(messenger, INFERENCE_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "capabilities" -> result.success(InferenceHost.capabilities(this))
                "systemState" -> result.success(InferenceHost.systemState(this))
                "pickModel" -> pickModel(result)
                "modelKind" -> runInference(result) {
                    InferenceHost.modelKind(this, call.argument<String>("path") ?: "")
                }
                "load" -> runInference(result) {
                    InferenceHost.load(
                        this,
                        call.argument<String>("path") ?: "",
                        call.argument<String>("kind") ?: "embedding",
                    )
                }
                "generate" -> runInference(result) {
                    InferenceHost.generate(
                        call.argument<String>("system") ?: "",
                        call.argument<String>("prompt") ?: "",
                        call.argument<String>("schema"),
                        call.argument<Int>("maxOutputTokens") ?: 256,
                    )
                }
                "embed" -> runInference(result) {
                    InferenceHost.embed(
                        call.argument<List<String>>("texts") ?: emptyList(),
                        call.argument<Int>("outputSize") ?: 256,
                    )
                }
                "unload" -> runInference(result) {
                    InferenceHost.unload()
                    null
                }
                "deleteModel" -> runInference(result) {
                    InferenceHost.deleteModel(this, call.argument<String>("path") ?: "")
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(messenger, FILES_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "pickTakeout" -> pickTakeout(result)
                "clearImportCache" -> {
                    io.execute {
                        TakeoutFiles.clear(this)
                        main.post { result.success(null) }
                    }
                }
                "exportFile" -> exportFile(
                    call.argument<String>("path"),
                    call.argument<String>("suggestedName"),
                    call.argument<String>("mimeType"),
                    result,
                )
                "openYouTubeVideo" -> result.success(openYouTubeVideo(call.argument<String>("videoId")))
                "shareImage" -> result.success(shareImage(call.argument<String>("path")))
                else -> result.notImplemented()
            }
        }
    }

    private fun pickTakeout(result: MethodChannel.Result) {
        if (pendingPick != null) {
            result.error("busy", "A file is already being picked", null)
            return
        }
        pendingPick = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf(
                    "application/json",
                    "application/zip",
                    "application/x-zip-compressed",
                    "application/octet-stream",
                    "text/plain",
                    "text/html",
                ),
            )
        }
        @Suppress("DEPRECATION")
        startActivityForResult(intent, REQUEST_PICK)
    }

    /** Runs blocking inference work off the UI thread; maps failures to codes. */
    private fun runInference(result: MethodChannel.Result, work: () -> Any?) {
        inference.execute {
            try {
                val value = work()
                main.post { result.success(value) }
            } catch (e: InferenceHost.Failure) {
                main.post { result.error(e.code, e.message, null) }
            } catch (e: Throwable) {
                main.post { result.error("internal", "Inference error", null) }
            }
        }
    }

    private fun pickModel(result: MethodChannel.Result) {
        if (pendingModelPick != null) {
            result.error("busy", "A file is already being picked", null)
            return
        }
        pendingModelPick = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
        }
        @Suppress("DEPRECATION")
        startActivityForResult(intent, REQUEST_MODEL)
    }

    private fun exportFile(
        path: String?,
        suggestedName: String?,
        mimeType: String?,
        result: MethodChannel.Result,
    ) {
        val source = path?.let { File(it) }
        // Only files inside this app's private storage may be exported.
        val allowed = source != null && source.isFile &&
            (source.canonicalPath.startsWith(cacheDir.canonicalPath) ||
                source.canonicalPath.startsWith(filesDir.canonicalPath))
        if (!allowed || pendingExport != null) {
            result.error("invalid", "Nothing to export", null)
            return
        }
        pendingExport = result to source!!
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = mimeType ?: "text/csv"
            putExtra(Intent.EXTRA_TITLE, suggestedName ?: "yt-warper-export.csv")
        }
        @Suppress("DEPRECATION")
        startActivityForResult(intent, REQUEST_EXPORT)
    }

    /** Opens the Android share sheet for an image in cache/share/ (user-initiated). */
    private fun shareImage(path: String?): Boolean {
        val file = path?.let { File(it) } ?: return false
        val shareDir = File(cacheDir, "share").canonicalPath
        if (!file.isFile || !file.canonicalPath.startsWith(shareDir)) return false
        val uri = androidx.core.content.FileProvider.getUriForFile(
            this,
            "$packageName.share",
            file,
        )
        val send = Intent(Intent.ACTION_SEND).apply {
            type = "image/png"
            putExtra(Intent.EXTRA_STREAM, uri)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        return try {
            startActivity(Intent.createChooser(send, null))
            true
        } catch (e: ActivityNotFoundException) {
            false
        }
    }

    private fun openYouTubeVideo(videoId: String?): Boolean {
        if (videoId == null || !VIDEO_ID.matches(videoId)) return false
        return try {
            startActivity(
                Intent(Intent.ACTION_VIEW, Uri.parse("https://www.youtube.com/watch?v=$videoId")),
            )
            true
        } catch (e: ActivityNotFoundException) {
            false
        }
    }

    @Deprecated("Uses the platform result API; FlutterActivity is not a ComponentActivity")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        when (requestCode) {
            REQUEST_PICK -> {
                val result = pendingPick ?: return
                pendingPick = null
                val uri = data?.data
                if (resultCode != Activity.RESULT_OK || uri == null) {
                    result.success(null)
                    return
                }
                io.execute {
                    try {
                        val info = TakeoutFiles.importToCache(this, uri)
                        main.post { result.success(info) }
                    } catch (e: TakeoutFiles.Rejected) {
                        main.post { result.error(e.code, e.message, null) }
                    } catch (e: SecurityException) {
                        main.post { result.error("read_failed", "Access to the file was denied", null) }
                    }
                }
            }
            REQUEST_MODEL -> {
                val result = pendingModelPick ?: return
                pendingModelPick = null
                val uri = data?.data
                if (resultCode != Activity.RESULT_OK || uri == null) {
                    result.success(null)
                    return
                }
                runInference(result) { InferenceHost.importModel(this, uri) }
            }
            REQUEST_EXPORT -> {
                val (result, source) = pendingExport ?: return
                pendingExport = null
                val uri = data?.data
                if (resultCode != Activity.RESULT_OK || uri == null) {
                    result.success(false)
                    return
                }
                io.execute {
                    try {
                        TakeoutFiles.writeToDocument(this, source, uri)
                        main.post { result.success(true) }
                    } catch (e: Exception) {
                        main.post { result.error("write_failed", "The file could not be written", null) }
                    } finally {
                        source.delete()
                    }
                }
            }
        }
    }

    /**
     * Reports what this installed package actually declares, read from the
     * package manager. It makes no network request of any kind.
     */
    private fun privacyStatus(): Map<String, Any> {
        val info = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            packageManager.getPackageInfo(
                packageName,
                PackageManager.PackageInfoFlags.of(PackageManager.GET_PERMISSIONS.toLong()),
            )
        } else {
            @Suppress("DEPRECATION")
            packageManager.getPackageInfo(packageName, PackageManager.GET_PERMISSIONS)
        }
        val requested = info.requestedPermissions?.toList() ?: emptyList()
        val flags = applicationInfo.flags
        return mapOf(
            "requestedPermissions" to requested,
            "allowBackup" to (flags and ApplicationInfo.FLAG_ALLOW_BACKUP != 0),
            "debuggable" to (flags and ApplicationInfo.FLAG_DEBUGGABLE != 0),
        )
    }

    private companion object {
        const val PRIVACY_CHANNEL = "yt_warper/privacy"
        const val FILES_CHANNEL = "yt_warper/files"
        const val REQUEST_PICK = 4101
        const val REQUEST_EXPORT = 4102
        const val REQUEST_MODEL = 4103
        const val INFERENCE_CHANNEL = "yt_warper/inference"
        val VIDEO_ID = Regex("^[A-Za-z0-9_-]{11}$")
    }
}
