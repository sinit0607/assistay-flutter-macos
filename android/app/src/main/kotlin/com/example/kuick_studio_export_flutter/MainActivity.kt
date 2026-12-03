package com.example.kuick_studio_export_flutter

import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Prevent Screenshot (DP-007). FLAG_SECURE blocks screenshots AND screen
        // recording, and blanks the app-switcher thumbnail — one flag covers
        // every capture route, so no plugin is needed.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "q_screen_protect")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "on" -> {
                        runOnUiThread {
                            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                        result.success(true)
                    }
                    "off" -> {
                        runOnUiThread {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                        result.success(true)
                    }
                    // iOS reports capture attempts; Android blocks them outright,
                    // so there is never anything to report here.
                    "isRecording" -> result.success(false)
                    else -> result.notImplemented()
                }
            }
    }
}
