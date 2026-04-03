# Notification Vault - Flutter App

A comprehensive notification history manager for Android that saves, organizes, and analyzes all your notifications permanently.

## 🎯 Features

### Core Features
- **Auto-Save Notifications**: Automatically captures and stores all notifications
- **Beautiful Timeline UI**: Modern Material 3 design with dark theme and glassmorphism
- **Smart Categories**: Automatic categorization (OTP, Banking, Social, Shopping, Calls, Promotions)
- **Search & Filter**: Full-text search and app-based filtering
- **Pin Important**: Star and pin important notifications
- **Notification Details**: View full notification details with copy/share options

### Advanced Features
- **OTP Extractor**: Automatically detects and extracts OTP codes
- **Analytics Dashboard**: Visualize notification patterns and top apps
- **Export Data**: Export to CSV and PDF formats
- **Private Lock**: PIN/Fingerprint security for your notification history
- **Retention Control**: Configure how long to keep notifications

## 📱 Screens

1. **Splash Screen** - Beautiful animated splash
2. **Onboarding** - 4-page introduction to features
3. **Permissions** - Request notification access
4. **Home Timeline** - Main notification list with tabs
5. **Notification Detail** - Full view with actions
6. **Search** - Search notifications by keyword
7. **Filter** - Filter by category
8. **Analytics** - Statistics and insights
9. **Export** - CSV/PDF export options
10. **Settings** - App configuration

## 🛠️ Tech Stack

- **Frontend**: Flutter (SDK 3.11+)
- **State Management**: setState (simple & effective)
- **Database**: SQLite (sqflite)
- **Native Integration**: MethodChannel for Android notification listener
- **UI Theme**: Material 3 with custom glassmorphism
- **Export**: PDF & CSV generation

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Database
  sqflite: ^2.3.2
  path: ^1.8.3

  # Permissions
  permission_handler: ^10.4.3

  # Security
  flutter_secure_storage: ^9.0.0
  local_auth: ^2.1.11

  # Export
  pdf: ^3.10.4
  csv: ^5.1.1
  path_provider: ^2.1.1
  open_filex: ^4.3.2

  # Utils
  intl: ^0.18.1
```

## 🚀 Setup Instructions

### 1. Prerequisites
- Flutter SDK 3.11 or higher
- Android Studio / VS Code with Flutter extension
- Android device/emulator (API 21+)

### 2. Install Dependencies

```bash
cd nofocation_apsssii
flutter pub get
```

### 3. Android Configuration

#### Add Permissions
Edit `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
```

**Note**: The notification listener permission (`BIND_NOTIFICATION_LISTENER_SERVICE`) is already added.

#### Update Gradle (Optional)
If you face build issues, ensure these in `android/app/build.gradle`:

```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

### 4. Run the App

```bash
# Connect your Android device or start emulator
flutter devices

# Run the app
flutter run
```

### 5. Grant Permissions

When the app launches:
1. Complete the onboarding screens
2. On the Permissions screen, tap **Enable Notification Access**
3. You'll be redirected to Android Settings
4. Find "Notification Vault" and enable the toggle
5. Go back to the app and continue

## 📱 Usage

### First Setup
1. Launch the app
2. Swipe through the onboarding screens (or skip)
3. Grant **Notification Access** permission (required)
4. Optional: Set up PIN/Fingerprint lock in Settings
5. Start receiving notifications!

### Daily Use
- **View Notifications**: Open the app to see all captured notifications
- **Search**: Tap search icon to find specific notifications
- **Filter**: Tap filter icon to view by category
- **Pin**: Long-press a notification to pin it
- **Details**: Tap a notification to view full details
- **Copy OTP**: If OTP detected, it's shown with copy button
- **Export**: Menu → Export → CSV/PDF
- **Analytics**: Menu → Analytics to see stats
- **Settings**: Menu → Settings for configuration

### Categories
Notifications are automatically categorized:
- **OTP**: Verification codes
- **Banking**: Bank apps, transactions, UPI
- **Social**: WhatsApp, Instagram, Facebook, Twitter
- **Shopping**: Amazon, Flipkart, Myntra
- **Calls**: Phone, Dialer
- **Promotions**: Sales, offers, spam
- **Other**: Unclassified

## 🔧 Project Structure

```
lib/
├── main.dart                    # App entry point & routing
├── core/
│   ├── theme/                   # App theme & styling
│   │   └── app_theme.dart       # Material 3, glassmorphism
│   ├── constants/               # App constants
│   │   └── app_constants.dart   # Categories, keys, configs
│   └── utils/                   # Helper functions
│       └── app_utils.dart       # Time formatting, icons
├── data/
│   ├── models/                  # Data models
│   │   └── notification_model.dart
│   └── local_db/               # Database layer
│       └── notification_db.dart # SQLite operations
├── features/                   # UI Screens
│   ├── onboarding/            # Onboarding flow
│   ├── notifications/         # Notification screens
│   ├── analytics/             # Statistics dashboard
│   ├── export/                # Export functionality
│   └── settings/              # Settings screen
└── services/                  # Business logic
    ├── notification_listener_service.dart
    ├── otp_extractor_service.dart
    ├── export_service.dart
    └── lock_service.dart

android/
├── app/
│   ├── src/main/
│   │   ├── AndroidManifest.xml          # Permissions & services
│   │   ├── kotlin/com/example/nofocation_apsssii/
│   │   │   ├── MainActivity.kt         # Flutter activity + MethodChannel
│   │   │   └── NotificationListener.kt # Native notification listener
│   │   └── res/xml/
│   │       └── notification_listener_config.xml
```

## 🎨 Design System

### Theme Colors
- **Primary**: #6366F1 (Indigo)
- **Secondary**: #8B5CF6 (Purple)
- **Accent**: #EC4899 (Pink)
- **Background**: #0F172A (Dark Slate)
- **Surface**: #1E293B (Dark Blue Gray)

### UI Features
- Material 3 components
- Glassmorphism effects (translucent cards)
- Dark mode only (optimized)
- Smooth animations
- Swipe-to-delete
- Long-press to pin

## 🔒 Security & Privacy

- All data stored **locally** on device
- **No cloud sync** - complete privacy
- Optional PIN/Biometric lock
- Data encryption via flutter_secure_storage
- You control data retention period
- Export manually when needed

## 🐛 Known Limitations

1. **Notification Listener**: Requires manual permission grant in Android Settings (can't be automated)
2. **Android Version**: Works on Android 5.0+ (API 21+)
3. **Battery Optimization**: May need to disable battery optimization for reliable background operation
4. **OEM Customizations**: Some heavily customized Android skins may have additional restrictions

## 🚧 Troubleshooting

### Notifications not appearing?
1. Check if Notification Access is granted in Android Settings
2. Disable battery optimization for the app
3. Restart the app completely
4. Check notification history in your phone is enabled

### Build errors?
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Permission issues?
The app needs `android.permission.BIND_NOTIFICATION_LISTENER_SERVICE` which is a system permission. Users must manually grant it in Settings.

## 📄 License

This project is created for educational and personal use.

## 🙋 Support

For issues, questions, or contributions, please open an issue on GitHub.

---

**Built with ❤️ using Flutter**
