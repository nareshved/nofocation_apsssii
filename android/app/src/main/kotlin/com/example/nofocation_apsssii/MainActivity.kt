package com.example.nofocation_apsssii

import android.content.Intent
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.EventChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "notification_vault/notifications"
    private val EVENT_CHANNEL = "notification_vault/notification_events"

    companion object {
        var eventChannel: EventChannel.EventSink? = null
        var methodChannelHandler: Handler? = null
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Set up MethodChannel for commands from Flutter to Native
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "startListening" -> {
                    startNotificationListener()
                    result.success(null)
                }
                "stopListening" -> {
                    stopNotificationListener()
                    result.success(null)
                }
                "isPermissionGranted" -> {
                    val isGranted = isNotificationListenerEnabled()
                    result.success(isGranted)
                }
                "requestPermission" -> {
                    requestNotificationPermission()
                    result.success(null)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }

        // Set up EventChannel for sending notifications from Native to Flutter
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventChannel = events
                    methodChannelHandler = Handler(Looper.getMainLooper())
                    NotificationListener.methodChannel = methodChannelHandler
                }

                override fun onCancel(arguments: Any?) {
                    eventChannel = null
                    methodChannelHandler = null
                }
            }
        )
    }

    private fun startNotificationListener() {
        val intent = Intent(this, NotificationListener::class.java)
        startService(intent)
    }

    private fun stopNotificationListener() {
        val intent = Intent(this, NotificationListener::class.java)
        stopService(intent)
    }

    private fun isNotificationListenerEnabled(): Boolean {
        val cn = componentName
        val flat = android.provider.Settings.Secure.getString(
            contentResolver,
            "enabled_notification_listeners"
        )
        return flat != null && flat.contains(cn.flattenToString())
    }

    private fun requestNotificationPermission() {
        if (!isNotificationListenerEnabled()) {
            val intent = Intent(android.provider.Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS)
            startActivity(intent)
        }
    }
}
