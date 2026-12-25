package com.fitizbaby.fitizbaby_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.webkit.ValueCallback
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val chooseProductPhoto = 4612
    private var pendingPhoto: ValueCallback<Array<Uri>>? = null

    fun pickPhoto(callback: ValueCallback<Array<Uri>>): Boolean {
        if (pendingPhoto != null) return false
        val picker = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "image/*"
            putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("image/jpeg", "image/png", "image/webp"))
        }
        return try {
            startActivityForResult(picker, chooseProductPhoto)
            pendingPhoto = callback
            true
        } catch (_: ActivityNotFoundException) {
            false
        }
    }

    fun cancelPhoto() {
        pendingPhoto?.onReceiveValue(null)
        pendingPhoto = null
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode != chooseProductPhoto) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val photo = data?.data?.takeIf {
            resultCode == RESULT_OK && it.scheme == "content" &&
                runCatching { contentResolver.getType(it) }.getOrNull() in
                    setOf("image/png", "image/jpeg", "image/webp")
        }
        pendingPhoto?.onReceiveValue(photo?.let { arrayOf(it) })
        pendingPhoto = null
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        flutterEngine.platformViewsController.registry.registerViewFactory(
            "fitizbaby/site", FitizSiteFactory(flutterEngine.dartExecutor.binaryMessenger, this)
        )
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
