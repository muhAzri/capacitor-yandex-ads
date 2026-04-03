package com.zrifapps.yandexads

import com.getcapacitor.JSObject
import com.getcapacitor.Plugin
import com.getcapacitor.PluginCall
import com.getcapacitor.PluginMethod
import com.getcapacitor.annotation.CapacitorPlugin

@CapacitorPlugin(name = "YandexAds")
class YandexAdsPlugin : Plugin() {

    private val implementation = YandexAds()

    @PluginMethod
    fun echo(call: PluginCall) {
        val value = call.getString("value") ?: ""
        val ret = JSObject().apply { put("value", implementation.echo(value)) }
        call.resolve(ret)
    }

    @PluginMethod
    fun showBannerView(call: PluginCall) {
        val x = call.getFloat("x", 0f)!!
        val y = call.getFloat("y", 0f)!!
        val width = call.getFloat("width", 320f)!!
        val height = call.getFloat("height", 50f)!!
        val viewType = call.getString("viewType", "android-view") ?: "android-view"

        activity.runOnUiThread {
            implementation.showBannerView(bridge, x, y, width, height, viewType)
        }
        call.resolve()
    }

    @PluginMethod
    fun hideBannerView(call: PluginCall) {
        activity.runOnUiThread {
            implementation.hideBannerView(bridge)
        }
        call.resolve()
    }
}
