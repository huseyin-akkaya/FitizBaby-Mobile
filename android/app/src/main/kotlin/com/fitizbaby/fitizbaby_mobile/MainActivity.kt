package com.fitizbaby.fitizbaby_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "fitizbaby/registration")
            .setMethodCallHandler { call, result ->
                if (call.method != "openRegistration") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val page = Uri.parse(call.arguments as? String ?: "")
                if (page.scheme !in listOf("http", "https") || page.host.isNullOrBlank() ||
                    page.path != "/register") {
                    result.error("INVALID_URL", "Invalid registration page", null)
                    return@setMethodCallHandler
                }
                try {
                    startActivity(Intent(Intent.ACTION_VIEW, page).addCategory(Intent.CATEGORY_BROWSABLE))
                    result.success(null)
                } catch (_: ActivityNotFoundException) {
                    result.error("NO_BROWSER", "No browser available", null)
                } catch (_: SecurityException) {
                    result.error("BLOCKED", "Browser access denied", null)
                }
            }
    }
}
