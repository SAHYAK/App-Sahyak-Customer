package `in`.sahyak.sahyak_customer

import android.content.Context
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** Direct Android vibration-motor haptics so tactile feedback stays crisp on Samsung devices. */
object SahyakHaptics {
    private const val CHANNEL = "in.sahyak/haptics"

    fun register(context: Context, messenger: BinaryMessenger) {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler { call, result ->
            try {
                val vibrator = resolveVibrator(context)
                if (vibrator == null || !vibrator.hasVibrator()) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                when (call.method) {
                    "vibrate" -> {
                        val ms = (call.argument<Int>("duration") ?: 50).toLong()
                        val amp = (call.argument<Int>("amplitude") ?: 255).coerceIn(1, 255)
                        triggerOneShot(vibrator, ms, amp)
                        result.success(true)
                    }
                    "pattern" -> {
                        val timings = (call.argument<List<Int>>("timings") ?: listOf(0, 50, 40, 75))
                            .map { it.toLong() }.toLongArray()
                        val amps = (call.argument<List<Int>>("amplitudes") ?: listOf(0, 255, 0, 255))
                            .toIntArray()
                        triggerWaveform(vibrator, timings, amps)
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("VIBRATION_ERROR", e.message, null)
            }
        }
    }

    private fun resolveVibrator(context: Context): Vibrator? =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            (context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)?.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            context.getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
        }

    private fun triggerOneShot(v: Vibrator, ms: Long, amp: Int) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val strength = if (v.hasAmplitudeControl()) amp else VibrationEffect.DEFAULT_AMPLITUDE
            v.vibrate(VibrationEffect.createOneShot(ms, strength))
        } else {
            @Suppress("DEPRECATION")
            v.vibrate(ms)
        }
    }

    private fun triggerWaveform(v: Vibrator, timings: LongArray, amps: IntArray) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val effect = if (v.hasAmplitudeControl()) {
                VibrationEffect.createWaveform(timings, amps, -1)
            } else {
                VibrationEffect.createWaveform(timings, -1)
            }
            v.vibrate(effect)
        } else {
            @Suppress("DEPRECATION")
            v.vibrate(timings, -1)
        }
    }
}
