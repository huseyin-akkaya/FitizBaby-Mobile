package com.fitizbaby.fitizbaby_mobile

import android.annotation.SuppressLint
import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.view.View
import android.webkit.*
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class FitizSiteFactory(private val messenger: BinaryMessenger, private val activity: MainActivity) :
    PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, id: Int, args: Any?): PlatformView =
        FitizSite(context, messenger, id, activity)
}

@SuppressLint("SetJavaScriptEnabled")
private class FitizSite(context: Context, messenger: BinaryMessenger, id: Int, private val activity: MainActivity) : PlatformView {
    private val channel = MethodChannel(messenger, "fitizbaby/site/$id")
    private val browser = WebView(context)
    private val cookies = CookieManager.getInstance()
    private val handler = Handler(Looper.getMainLooper())
    private var origin = ""
    private var session = ""
    private var disposed = false
    private var started = false

    // The web UI can sign out without navigating (React). Never pass tokens to JavaScript.
    private val checkSession = object : Runnable {
        override fun run() {
            if (disposed) return
            if (cookies.getCookie(origin)?.split("; ")?.contains(session) != true) {
                channel.invokeMethod("expired", null)
            } else handler.postDelayed(this, 2000)
        }
    }

    init {
        browser.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = true
            allowFileAccess = false
            allowContentAccess = false
            mixedContentMode = WebSettings.MIXED_CONTENT_NEVER_ALLOW
        }
        cookies.setAcceptThirdPartyCookies(browser, false)
        browser.webChromeClient = object : WebChromeClient() {
            override fun onShowFileChooser(
                view: WebView, callback: ValueCallback<Array<Uri>>, params: FileChooserParams
            ): Boolean {
                if (disposed || !started || view.url?.startsWith("$origin/") != true) return false
                val capture = params.isCaptureEnabled && Uri.parse(view.url).path == "/etiket"
                return activity.pickPhoto(callback, capture)
            }
        }
        browser.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean {
                val uri = request.url
                return uri.scheme != "https" || uri.encodedAuthority != Uri.parse(origin).encodedAuthority
            }

            override fun onPageFinished(view: WebView, url: String) {
                if (!disposed) channel.invokeMethod("loaded", null)
            }

            override fun onReceivedError(view: WebView, request: WebResourceRequest, error: WebResourceError) {
                if (request.isForMainFrame && !disposed) channel.invokeMethod("error", null)
            }

            override fun onReceivedHttpError(view: WebView, request: WebResourceRequest, response: WebResourceResponse) {
                if (request.isForMainFrame && !disposed) channel.invokeMethod("error", null)
            }
        }
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val url = call.argument<String>("origin").orEmpty()
                    val token = call.argument<String>("cookie").orEmpty()
                    if (started || !url.matches(Regex("https://[a-zA-Z0-9.-]+(:[0-9]+)?")) ||
                        !token.matches(Regex("__Host-fitizbaby_session=[A-Za-z0-9_-]{43}"))) {
                        channel.invokeMethod("error", null)
                    } else {
                        started = true
                        origin = url
                        session = token
                        cookies.setCookie(origin, "$session; Secure; HttpOnly; Path=/; SameSite=Lax") { ok ->
                            if (!disposed && ok) {
                                browser.loadUrl("$origin/")
                                handler.postDelayed(checkSession, 2000)
                            } else if (!disposed) channel.invokeMethod("error", null)
                        }
                    }
                    result.success(null)
                }
                "scanLabel" -> {
                    if (started && !disposed) browser.loadUrl("$origin/etiket")
                    result.success(null)
                }
                "addProduct" -> {
                    if (started && !disposed) browser.loadUrl("$origin/products?add=1")
                    result.success(null)
                }
                "back" -> {
                    if (!started || disposed || browser.url?.startsWith("$origin/") != true) {
                        result.success(true)
                        return@setMethodCallHandler
                    }
                    // Close an open dialog before changing the page or leaving the account.
                    browser.evaluateJavascript(
                        """(function() {
                            const close = document.querySelector('dialog.filiz-panel[open] header button');
                            if (close) { close.click(); return true; }
                            const menu = document.querySelector('.member-navbar button[aria-expanded="true"]');
                            if (menu) { menu.click(); return true; }
                            return false;
                        })()"""
                    ) { handled ->
                        val current = browser.url
                        when {
                            disposed || handled == "true" -> result.success(true)
                            browser.canGoBack() -> {
                                browser.goBack()
                                result.success(true)
                            }
                            current == "$origin/" -> result.success(false)
                            else -> {
                                // Replace the entry so Back cannot loop between home and the deep link.
                                if (current?.startsWith("$origin/") == true) {
                                    browser.evaluateJavascript("window.location.replace('/')", null)
                                }
                                result.success(true)
                            }
                        }
                    }
                }
                "reload" -> { browser.reload(); result.success(null) }
                else -> result.notImplemented()
            }
        }
    }

    override fun getView(): View = browser

    override fun dispose() {
        disposed = true
        activity.cancelPhoto()
        channel.setMethodCallHandler(null)
        handler.removeCallbacks(checkSession)
        browser.stopLoading()
        if (started) {
            cookies.setCookie(origin, "__Host-fitizbaby_session=; Secure; HttpOnly; Path=/; Max-Age=0")
            WebStorage.getInstance().deleteOrigin(origin)
        }
        browser.clearHistory()
        browser.destroy()
    }
}
