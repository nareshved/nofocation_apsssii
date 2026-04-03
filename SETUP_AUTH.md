# 🔐 Authentication Setup Guide

The Notification Vault app requires Android notification listener permission which must be granted manually by the user.

## 📱 Granting Notification Access

### Step-by-Step Process:

1. **Install and launch the app**

2. **Navigate to Permissions screen** (automatically shown after onboarding)

3. **Tap "Enable Notification Access" button**
   - This opens Android Settings
   - You'll see a list of apps with notification access

4. **Find "Notification Vault" in the list**
   - It may appear as "nofocation_apsssii" (package name)
   - Or as "Notification Vault" (app label)

5. **Toggle the switch ON**
   ```
   [✓] Allow notification access
   ```

6. **Return to the app**
   - Press back button or tap the app icon
   - Notifications will now be captured!

## ⚠️ Troubleshooting

### Permission not showing?
- Make sure you're on Android 5.0+ (API 21+)
- Check if the app is installed correctly
- Try restarting the app

### Notifications still not captured?
1. **Check if permission is granted**:
   - Go to Settings → Apps → Notification Vault → Advanced → Notification Access
   - Ensure toggle is ON

2. **Disable battery optimization**:
   - Settings → Apps → Notification Vault → Battery → Unrestricted
   - Or: Settings → Battery → Battery optimization → All apps → Notification Vault → Don't optimize

3. **Grant additional permissions** (optional but recommended):
   - Storage: For export functionality
   - Biometric/Fingerprint: For app lock feature

4. **Restart the app completely**
   - Close from recent apps
   - Launch again

## 🎯 Testing the Setup

After granting permission, test with these actions:

- Send yourself a WhatsApp message
- Receive an SMS with OTP
- Get a phone call
- Any app notification

All should appear in the Notification Vault app within seconds!

## 📚 Native Implementation Details

The app uses Android's `NotificationListenerService`:

```kotlin
// android/app/src/main/kotlin/com/example/nofocation_apsssii/NotificationListener.kt
class NotificationListener : NotificationListenerService() {
    override fun onNotificationPosted(sbn: StatusBarNotification) {
        // Capture notification data
        // Send to Flutter via EventChannel
    }
}
```

### Required in AndroidManifest.xml:
```xml
<uses-permission android:name="android.permission.BIND_NOTIFICATION_LISTENER_SERVICE" />

<service
    android:name=".NotificationListener"
    android:permission="android.permission.BIND_NOTIFICATION_LISTENER_SERVICE"
    android:exported="true">
    <intent-filter>
        <action android:name="android.service.notification.NotificationListenerService" />
    </intent-filter>
    <meta-data
        android:name="android.service.notification"
        android:resource="@xml/notification_listener_config" />
</service>
```

### Flutter Side:
```dart
// MethodChannel for control
static const MethodChannel _channel = MethodChannel('notification_vault/notifications');

// EventChannel for real-time notifications
EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL)
    .setStreamHandler(...);
```

---

## ✅ Complete Setup Checklist

- [ ] App installed successfully
- [ ] Onboarding completed
- [ ] Notification Access permission granted ✅
- [ ] Test notification received and appears in app
- [ ] (Optional) Storage permission granted for export
- [ ] (Optional) Biometric permission granted for lock
- [ ] Battery optimization disabled for reliable background operation

---

**Note**: This permission cannot be automated by Flutter - it's an Android security requirement. The user must manually grant it in Settings. This is standard for all notification history apps (like濾).
