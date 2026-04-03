package com.example.nofocation_apsssii

import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import android.content.Intent
import android.app.Notification
import android.graphics.Bitmap
import androidx.core.app.NotificationCompat

/**
 * Notification Listener Service that captures all notifications
 * and sends them to Flutter via MethodChannel
 */
class NotificationListener : NotificationListenerService() {

    companion object {
        private const val TAG = "NotificationListener"
        var methodChannel: android.os.Handler? = null
    }

    override fun onListenerConnected() {
        super.onListenerConnected()
        Log.d(TAG, "Notification listener connected")
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()
        Log.d(TAG, "Notification listener disconnected")
    }

    override fun onNotificationPosted(statusBarNotification: StatusBarNotification) {
        super.onNotificationPosted(statusBarNotification)

        try {
            val notification = statusBarNotification.notification
            val packageName = statusBarNotification.packageName
            val appName = getAppName(packageName)
            val title = getNotificationTitle(notification)
            val message = getNotificationText(notification)
            val timestamp = statusBarNotification.postTime

            // Create map to send to Flutter
            val notificationData = HashMap<String, Any>()
            notificationData["packageName"] = packageName
            notificationData["appName"] = appName
            notificationData["title"] = title ?: ""
            notificationData["message"] = message ?: ""
            notificationData["timestamp"] = timestamp

            // Send to Flutter via MethodChannel
            methodChannel?.let { handler ->
                handler.post {
                    try {
                        // Use the Flutter engine's binary messenger to send event
                        val eventChannel = com.example.nofocation_apsssii.MainActivity.eventChannel
                        eventChannel?.success(notificationData)
                    } catch (e: Exception) {
                        Log.e(TAG, "Error sending notification to Flutter: ${e.message}")
                    }
                }
            }

            Log.d(TAG, "Notification captured: $appName - $title")

        } catch (e: Exception) {
            Log.e(TAG, "Error processing notification: ${e.message}")
        }
    }

    override fun onNotificationRemoved(statusBarNotification: StatusBarNotification) {
        super.onNotificationRemoved(statusBarNotification)
        // We keep notifications in our database even after removal
    }

    private fun getAppName(packageName: CharSequence): String {
        return try {
            val packageManager = packageManager
            val applicationInfo = packageManager.getApplicationInfo(packageName.toString(), 0)
            val applicationLabel = packageManager.getApplicationLabel(applicationInfo)
            applicationLabel.toString()
        } catch (e: Exception) {
            packageName.toString()
        }
    }

    private fun getNotificationTitle(notification: Notification): String? {
        return notification.extras.getString(Notification.EXTRA_TITLE)
    }

    private fun getNotificationText(notification: Notification): String? {
        var text = notification.extras.getString(Notification.EXTRA_TEXT)
        if (text.isNullOrEmpty()) {
            text = notification.extras.getString(Notification.EXTRA_BIG_TEXT)
        }
        return text
    }

    // Bitmap extraction not currently needed
    // private fun extractBitmap(notification: Notification): Bitmap? {
    //     return notification.largeIcon?.bitmap
    // }
}
