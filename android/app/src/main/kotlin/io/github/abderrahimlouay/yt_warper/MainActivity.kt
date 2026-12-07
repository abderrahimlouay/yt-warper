package io.github.abderrahimlouay.yt_warper

import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PRIVACY_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getPrivacyStatus" -> result.success(privacyStatus())
                    else -> result.notImplemented()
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
    }
}
