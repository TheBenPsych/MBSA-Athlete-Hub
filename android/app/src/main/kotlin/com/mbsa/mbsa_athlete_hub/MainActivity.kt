package com.mbsa.mbsa_athlete_hub

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * Main screen. Also answers the built-in updater (lib/update/updater.dart):
 * it can open Android's installer for a downloaded APK, open the
 * "Install unknown apps" setting, and open a web link.
 */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "mbsa/updater")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "canInstallPackages" -> result.success(
                            Build.VERSION.SDK_INT < Build.VERSION_CODES.O ||
                                packageManager.canRequestPackageInstalls()
                        )
                        "openInstallPermissionSettings" -> {
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                startActivity(
                                    Intent(
                                        Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                        Uri.parse("package:$packageName")
                                    )
                                )
                            }
                            result.success(null)
                        }
                        "installApk" -> {
                            val path = call.argument<String>("path")
                            val file = path?.let { File(it) }
                            val updatesDir = File(cacheDir, "updates").canonicalPath
                            if (file == null || !file.exists() ||
                                !file.canonicalPath.startsWith(updatesDir)
                            ) {
                                result.error("no_file", "Update file not found", null)
                            } else {
                                val uri = FileProvider.getUriForFile(
                                    this, "$packageName.updates", file
                                )
                                val intent = Intent(Intent.ACTION_VIEW).apply {
                                    setDataAndType(uri, "application/vnd.android.package-archive")
                                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                                }
                                startActivity(intent)
                                result.success(null)
                            }
                        }
                        "openUrl" -> {
                            val url = call.argument<String>("url")
                            if (url != null && url.startsWith("https://github.com/")) {
                                startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                            }
                            result.success(null)
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("failed", e.message, null)
                }
            }
    }
}
