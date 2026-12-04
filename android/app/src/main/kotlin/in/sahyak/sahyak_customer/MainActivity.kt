package `in`.sahyak.sahyak_customer

import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** Handles native Android intents and vibration-motor haptics. */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        SahyakHaptics.register(this, flutterEngine.dartExecutor.binaryMessenger)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "in.sahyak/device_bridge")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "dialPhone" -> {
                        val raw = call.argument<String>("phone").orEmpty()
                        val cleaned = raw.replace(Regex("[^0-9+]"), "")
                        result.success(launchViewOrDial(Intent(Intent.ACTION_DIAL, Uri.parse("tel:$cleaned"))))
                    }
                    "openUrl" -> {
                        val url = call.argument<String>("url").orEmpty()
                        result.success(launchViewOrDial(Intent(Intent.ACTION_VIEW, Uri.parse(url))))
                    }
                    "openMaps" -> {
                        val query = call.argument<String>("query").orEmpty()
                        val geoOk = launchViewOrDial(Intent(Intent.ACTION_VIEW, Uri.parse("geo:0,0?q=${Uri.encode(query)}")))
                        if (geoOk) {
                            result.success(true)
                        } else {
                            result.success(launchViewOrDial(Intent(Intent.ACTION_VIEW, Uri.parse("https://maps.google.com/?q=${Uri.encode(query)}"))))
                        }
                    }
                    "shareText" -> {
                        val subject = call.argument<String>("subject") ?: "Sahyak"
                        val text = call.argument<String>("text").orEmpty()
                        val send = Intent(Intent.ACTION_SEND).apply {
                            type = "text/plain"
                            putExtra(Intent.EXTRA_SUBJECT, subject)
                            putExtra(Intent.EXTRA_TEXT, text)
                        }
                        result.success(launchViewOrDial(Intent.createChooser(send, subject)))
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun launchViewOrDial(intent: Intent): Boolean {
        return try {
            startActivity(intent)
            true
        } catch (_: Exception) {
            false
        }
    }
}
