# ⚡ Quick Reference Card

## 🚀 3-Step Start

```bash
# 1. Install dependencies
flutter pub get

# 2. Connect device & run
flutter devices
flutter run

# 3. Grant notification permission (see SETUP_AUTH.md)
```

---

## 📁 Key Files

| File/Folder | Purpose |
|-------------|---------|
| `lib/main.dart` | App entry point, routing |
| `lib/features/notifications/notification_home_screen.dart` | Main timeline |
| `lib/services/notification_listener_service.dart` | Notification capture |
| `lib/data/local_db/notification_db.dart` | SQLite database |
| `android/app/src/main/AndroidManifest.xml` | Android permissions |
| `android/app/src/main/kotlin/.../NotificationListener.kt` | Native listener |

---

## 🔧 Common Commands

```bash
# Run on device
flutter run

# Build release APK
flutter build apk --release

# Clean & rebuild
flutter clean && flutter pub get

# Analyze code
flutter analyze

# Run tests
flutter test

# Generate demo data (in app)
# Settings → Data Management → Generate Demo Data
```

---

## 🐛 Quick Fixes

| Problem | Solution |
|---------|----------|
| Build fails | `flutter clean && flutter pub get` |
| Dependencies error | Delete `pubspec.lock`, run `flutter pub get` |
| Gradle error | `cd android && ./gradlew clean` |
| Notifications not captured | Grant permission in Settings (see SETUP_AUTH.md) |
| App crashes | Run `flutter logs` to see error |

---

## 📱 Features Quick List

✅ Auto-capture notifications
✅ Smart categories (OTP, Banking, Social, Shopping, Calls, Promotions)
✅ OTP auto-detection
✅ Search & filter
✅ Pin important notifications
✅ Analytics dashboard
✅ Export CSV/PDF
✅ PIN + Biometric lock
✅ Internationalization (EN/HI)
✅ Demo data generator

---

## 🎨 Theme Colors

```dart
primary: #6366F1 (Indigo)
secondary: #8B5CF6 (Purple)
accent: #EC4899 (Pink)
background: #0F172A (Dark Slate)
surface: #1E293B (Dark Blue Gray)
```

Edit in: `lib/core/theme/app_theme.dart`

---

## 📞 Need Help?

1. **README.md** - Complete documentation
2. **SETUP_GUIDE.md** - Installation steps
3. **SETUP_AUTH.md** - Permission guide
4. **DEPLOYMENT.md** - Build & release
5. **SCREENSHOTS.md** - Capturing screenshots

---

**Project Status: ✅ 100% Complete & Ready**
