import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations_delegate.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/permission_screen.dart';
import 'features/notifications/notification_home_screen.dart';
import 'features/notifications/notification_detail_screen.dart';
import 'features/notifications/notification_search_screen.dart';
import 'features/notifications/notification_filter_screen.dart';
import 'features/analytics/analytics_screen.dart';
import 'features/export/export_screen.dart';
import 'features/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isOnboarded = prefs.getBool('is_onboarded') ?? false;

  runApp(NotificationVaultApp(isOnboarded: isOnboarded));
}

class NotificationVaultApp extends StatelessWidget {
  final bool isOnboarded;

  const NotificationVaultApp({
    super.key,
    required this.isOnboarded,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notification Vault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // Localization
      localizationsDelegates: [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'), // English
        Locale('hi', 'IN'), // Hindi
      ],
      locale: const Locale('en', 'US'), // Default language
      initialRoute: isOnboarded ? '/home' : '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/permissions': (context) => const PermissionScreen(),
        '/home': (context) => const NotificationHomeScreen(),
        '/search': (context) => const NotificationSearchScreen(),
        '/filter': (context) => const NotificationFilterScreen(),
        '/analytics': (context) => const AnalyticsScreen(),
        '/export': (context) => const ExportScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
