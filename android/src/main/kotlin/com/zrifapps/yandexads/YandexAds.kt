package com.zrifapps.yandexads

import android.widget.FrameLayout
import com.getcapacitor.Bridge
import com.getcapacitor.Logger

class YandexAds {

    private var bannerContainer: FrameLayout? = null

    fun echo(value: String): String {
        Logger.info("YandexAds", value)
        return value
    }

    fun showBannerView(
        bridge: Bridge,
        x: Float,
        y: Float,
        width: Float,
        height: Float,
        viewType: String,
    ) {
        val context = bridge.context
        val density = context.resources.displayMetrics.density

        // Convert CSS pixels → device pixels
        val xPx = (x * density).toInt()
        val yPx = (y * density).toInt()
        val widthPx = (width * density).toInt()
        val heightPx = (height * density).toInt()

        hideBannerView(bridge)

        val container = FrameLayout(context)
        bannerContainer = container

        val nativeView = when (viewType) {
            "compose" -> PlaceholderComposeBannerView(context)
            else -> PlaceholderBannerView(context) // "android-view" (default)
        }

        container.addView(nativeView, FrameLayout.LayoutParams(widthPx, heightPx))

        // Add container as an overlay on top of the WebView
        val rootView = bridge.activity.window.decorView.rootView as android.view.ViewGroup
        val params = FrameLayout.LayoutParams(widthPx, heightPx).apply {
            leftMargin = xPx
            topMargin = yPx
        }
        rootView.addView(container, params)

        Logger.info("YandexAds", "showBannerView type=$viewType x=$xPx y=$yPx w=$widthPx h=$heightPx")
    }

    fun hideBannerView(bridge: Bridge) {
        bannerContainer?.let { container ->
            val rootView = bridge.activity.window.decorView.rootView as android.view.ViewGroup
            rootView.removeView(container)
            bannerContainer = null
            Logger.info("YandexAds", "hideBannerView: removed")
        }
    }
}
