package com.fitizbaby.fitizbaby_mobile

import android.content.ActivityNotFoundException
import android.content.Intent
import android.content.ClipData
import android.provider.MediaStore
import android.os.Handler
import android.os.Looper
import androidx.core.content.FileProvider
import java.io.File
import android.net.Uri
import android.webkit.ValueCallback
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val chooseProductPhoto = 4612
    private var pendingPhoto: ValueCallback<Array<Uri>>? = null

    private val captureLabel = 4613
    private var captureFile: File? = null
    private var captureUri: Uri? = null

    // Only grant the camera temporary access to a fresh private cache file.
    private fun openCamera(callback: ValueCallback<Array<Uri>>): Boolean {
        return try {
            val dir = File(cacheDir, "label-camera").apply { mkdirs() }
            dir.listFiles()?.filter { it.lastModified() < System.currentTimeMillis() - 300000L }
                ?.forEach { it.delete() }
            val photo = File.createTempFile("label-", ".jpg", dir)
            captureFile = photo
            val uri = FileProvider.getUriForFile(this, "$packageName.labelphotos", photo)
            captureUri = uri
            val camera = Intent(MediaStore.ACTION_IMAGE_CAPTURE).apply {
                putExtra(MediaStore.EXTRA_OUTPUT, uri)
                clipData = ClipData.newRawUri("label", uri)
                addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION or Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            startActivityForResult(camera, captureLabel)
            pendingPhoto = callback
            true
        } catch (_: Exception) {
            clearCapture(false)
            callback.onReceiveValue(null)
            android.widget.Toast.makeText(this, "Kamera açılamadı. Galeriden fotoğraf seçebilirsin.", android.widget.Toast.LENGTH_LONG).show()
            true
        }
    }

    private fun clearCapture(consumed: Boolean) {
        captureUri?.let { revokeUriPermission(it, Intent.FLAG_GRANT_WRITE_URI_PERMISSION or Intent.FLAG_GRANT_READ_URI_PERMISSION) }
        captureFile?.let { file ->
            // WebView reads the result asynchronously after the callback.
            if (consumed) Handler(Looper.getMainLooper()).postDelayed({ file.delete() }, 300000L)
            else file.delete()
        }
        captureUri = null
        captureFile = null
    }

    fun pickPhoto(callback: ValueCallback<Array<Uri>>, capture: Boolean): Boolean {
        if (pendingPhoto != null) return false
        if (capture) return openCamera(callback)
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
        clearCapture(false)
        pendingPhoto?.onReceiveValue(null)
        pendingPhoto = null
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == captureLabel) {
            val result = captureUri?.takeIf { resultCode == RESULT_OK && (captureFile?.length() ?: 0L) > 0L }
            pendingPhoto?.onReceiveValue(result?.let { arrayOf(it) })
            pendingPhoto = null
            clearCapture(result != null)
            return
        }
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
