package io.github.abderrahimlouay.yt_warper

import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import java.io.BufferedInputStream
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.util.zip.ZipInputStream

/**
 * Copies a user-picked Takeout file into app-private cache so Dart can stream it
 * (docs/TAKEOUT_IMPORT_SPEC.md §8, docs/PRIVACY_AND_SECURITY.md §10).
 *
 * Zip archives are read as a stream. Only `.json` entries whose content looks
 * like an activity array are written, each under a fixed name (`<n>.json`):
 * entry names are never used as paths, so zip-slip is impossible. Extraction is
 * capped in entries and bytes to defeat zip bombs. Nothing here touches the
 * network.
 */
object TakeoutFiles {
    const val MAX_TOTAL_BYTES = 2L * 1024 * 1024 * 1024
    const val MAX_ZIP_ENTRIES = 20_000
    private const val SNIFF_BYTES = 4096

    class Rejected(val code: String, message: String) : Exception(message)

    fun cacheDir(context: Context) = File(context.cacheDir, "import")

    fun clear(context: Context) {
        cacheDir(context).deleteRecursively()
    }

    fun importToCache(context: Context, uri: Uri): Map<String, Any?> {
        clear(context)
        val dir = cacheDir(context).apply { mkdirs() }
        val (displayName, size) = queryMeta(context, uri)
        val input = context.contentResolver.openInputStream(uri)
            ?: throw Rejected("read_failed", "Could not open the file")
        try {
            BufferedInputStream(input).use { stream ->
                stream.mark(8)
                val signature = ByteArray(4)
                val read = readFully(stream, signature)
                stream.reset()
                val isZip = read == 4 && signature[0] == 0x50.toByte() &&
                    signature[1] == 0x4B.toByte() && signature[2] == 0x03.toByte() &&
                    signature[3] == 0x04.toByte()
                return if (isZip) {
                    extractZip(stream, dir, displayName, size)
                } else {
                    val out = File(dir, "0.json")
                    FileOutputStream(out).use { copyCapped(stream, it, MAX_TOTAL_BYTES) }
                    mapOf(
                        "displayName" to displayName,
                        "sizeBytes" to size,
                        "kind" to "file",
                        "files" to listOf(out.path),
                        "htmlHistoryEntries" to 0,
                    )
                }
            }
        } catch (e: IOException) {
            clear(context)
            if (dir.usableSpace < 8L * 1024 * 1024) {
                throw Rejected("storage_full", "Not enough free storage")
            }
            throw Rejected("read_failed", "The file could not be read")
        } catch (e: Rejected) {
            clear(context)
            throw e
        }
    }

    private fun extractZip(
        stream: InputStream,
        dir: File,
        displayName: String?,
        size: Long?,
    ): Map<String, Any?> {
        val files = mutableListOf<String>()
        var entries = 0
        var total = 0L
        var htmlHistory = 0
        ZipInputStream(stream).use { zip ->
            while (true) {
                val entry = zip.nextEntry ?: break
                entries++
                if (entries > MAX_ZIP_ENTRIES) {
                    throw Rejected("zip_unsafe", "Too many entries in the archive")
                }
                if (entry.isDirectory) continue
                val lower = entry.name.lowercase()
                if (lower.endsWith(".html") && lower.contains("history")) {
                    htmlHistory++
                    continue
                }
                if (!lower.endsWith(".json")) continue
                val head = ByteArray(SNIFF_BYTES)
                val headLength = readFully(zip, head)
                if (!looksLikeActivityJson(head, headLength)) continue
                val out = File(dir, "${files.size}.json")
                FileOutputStream(out).use { o ->
                    o.write(head, 0, headLength)
                    total += headLength
                    if (total > MAX_TOTAL_BYTES) {
                        throw Rejected("too_large", "The archive is too large")
                    }
                    total += copyCapped(zip, o, MAX_TOTAL_BYTES - total)
                }
                files.add(out.path)
            }
        }
        return mapOf(
            "displayName" to displayName,
            "sizeBytes" to size,
            "kind" to "zip",
            "files" to files,
            "htmlHistoryEntries" to htmlHistory,
        )
    }

    private fun looksLikeActivityJson(head: ByteArray, length: Int): Boolean {
        var text = String(head, 0, length, Charsets.UTF_8)
        if (text.startsWith("﻿")) text = text.substring(1)
        return text.trimStart().startsWith("[") && text.contains("\"time\"")
    }

    private fun readFully(input: InputStream, buffer: ByteArray): Int {
        var offset = 0
        while (offset < buffer.size) {
            val n = input.read(buffer, offset, buffer.size - offset)
            if (n < 0) break
            offset += n
        }
        return offset
    }

    private fun copyCapped(input: InputStream, output: OutputStream, limit: Long): Long {
        val buffer = ByteArray(64 * 1024)
        var copied = 0L
        while (true) {
            val n = input.read(buffer)
            if (n < 0) break
            copied += n
            if (copied > limit) throw Rejected("too_large", "The file is too large")
            output.write(buffer, 0, n)
        }
        return copied
    }

    private fun queryMeta(context: Context, uri: Uri): Pair<String?, Long?> {
        context.contentResolver.query(
            uri,
            arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
            null,
            null,
            null,
        )?.use { c ->
            if (c.moveToFirst()) {
                val nameIdx = c.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                val sizeIdx = c.getColumnIndex(OpenableColumns.SIZE)
                val name = if (nameIdx >= 0 && !c.isNull(nameIdx)) c.getString(nameIdx) else null
                val size = if (sizeIdx >= 0 && !c.isNull(sizeIdx)) c.getLong(sizeIdx) else null
                return name to size
            }
        }
        return null to null
    }

    /** Copies an app-private file to a user-chosen document (export). */
    fun writeToDocument(context: Context, source: File, target: Uri) {
        val out = context.contentResolver.openOutputStream(target, "wt")
            ?: throw Rejected("write_failed", "Could not open the destination")
        out.use { o -> source.inputStream().use { it.copyTo(o) } }
    }
}
