package com.example.flutter_exam

import android.content.pm.PackageManager
import android.nfc.NfcAdapter
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {

    private val SECURITY_CHANNEL = "device.security/checks"
    private val NFC_CHANNEL = "nfc_checker"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Developer Mode Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SECURITY_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isDeveloperMode" -> {
                        val isDevMode = Settings.Global.getInt(
                            contentResolver,
                            Settings.Global.DEVELOPMENT_SETTINGS_ENABLED, 0
                        ) != 0

                        val isAdbEnabled = Settings.Global.getInt(
                            contentResolver,
                            Settings.Global.ADB_ENABLED, 0
                        ) != 0

                        result.success(isDevMode || isAdbEnabled)
                    }
                    else -> result.notImplemented()
                }
            }

        // NFC Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NFC_CHANNEL)
            .setMethodCallHandler { call, result ->

                val packageManager = applicationContext.packageManager
                val adapter = NfcAdapter.getDefaultAdapter(applicationContext)

                when (call.method) {

                    "hasNfc" -> {
                        val hasNfc = packageManager.hasSystemFeature(PackageManager.FEATURE_NFC)
                        result.success(hasNfc)
                    }

                    "isNfcEnabled" -> {
                        result.success(adapter?.isEnabled == true)
                    }

                    else -> result.notImplemented()
                }
            }
    }
}