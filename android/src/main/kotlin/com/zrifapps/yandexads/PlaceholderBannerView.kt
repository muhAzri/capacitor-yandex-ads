package com.zrifapps.yandexads

import android.content.Context
import android.graphics.Color
import android.view.Gravity
import android.widget.FrameLayout
import android.widget.TextView

/**
 * Traditional Android View placeholder.
 *
 * This is where you would embed the real Yandex BannerAdView:
 *   val ad = BannerAdView(context)
 *   ad.setAdUnitId("your-unit-id")
 *   ad.setAdSize(BannerAdSize.fixedSize(width, height))
 *   ad.loadAd(AdRequest.Builder().build())
 *   addView(ad, LayoutParams(MATCH_PARENT, MATCH_PARENT))
 */
class PlaceholderBannerView(context: Context) : FrameLayout(context) {

    init {
        setBackgroundColor(Color.parseColor("#FF6600"))

        val label = TextView(context).apply {
            text = "Yandex Ads\n[Android View]"
            setTextColor(Color.WHITE)
            textSize = 13f
            gravity = Gravity.CENTER
        }
        addView(label, LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT))
    }
}
