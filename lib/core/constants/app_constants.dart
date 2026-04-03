class AppConstants {
  static const String appName = 'Notification Vault';
  static const String appVersion = '1.0.0';

  // Categories
  static const String categoryAll = 'All';
  static const String categoryImportant = 'Important';
  static const String categoryOTP = 'OTP';
  static const String categoryBanking = 'Banking';
  static const String categorySocial = 'Social';
  static const String categoryShopping = 'Shopping';
  static const String categoryCalls = 'Calls';
  static const String categoryPromotions = 'Promotions';
  static const String categoryOther = 'Other';

  static const List<String> allCategories = [
    categoryAll,
    categoryImportant,
    categoryOTP,
    categoryBanking,
    categorySocial,
    categoryShopping,
    categoryCalls,
    categoryPromotions,
    categoryOther,
  ];

  // Retention settings
  static const int defaultRetentionDays = 30;
  static const int maxRetentionDays = 365;

  // Database
  static const String dbName = 'notification_vault.db';
  static const int dbVersion = 1;

  // Keys
  static const String keyIsOnboarded = 'is_onboarded';
  static const String keyLockEnabled = 'lock_enabled';
  static const String keyPin = 'user_pin';
  static const String keyNotificationPermission = 'notification_permission';
  static const String keyRetentionDays = 'retention_days';
}
