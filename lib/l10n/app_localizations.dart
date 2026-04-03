import 'package:flutter/material.dart';

/// Application-wide localization support
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // App
      'appName': 'Notification Vault',
      'appVersion': 'Version 1.0.0',

      // Onboarding
      'onboardingTitle1': 'Secure Notification History',
      'onboardingDesc1':
          'Never lose important notifications again. All your notifications are saved securely on your device.',
      'onboardingTitle2': 'Smart Search & Filter',
      'onboardingDesc2':
          'Find any notification instantly with powerful search and filtering options by app, category, or keywords.',
      'onboardingTitle3': 'Mark Important',
      'onboardingDesc3':
          'Pin important notifications and organize them for easy access whenever you need them.',
      'onboardingTitle4': 'Insights & Analytics',
      'onboardingDesc4':
          'Get detailed analytics about your notification patterns and see which apps send the most alerts.',
      'next': 'Next',
      'getStarted': 'Get Started',
      'skip': 'Skip',

      // Permissions
      'permissionsTitle': 'Required Permissions',
      'permissionsDesc':
          'We need these permissions to provide you with the best notification management experience.',
      'notificationPermission': 'Notification Access',
      'notificationPermissionDesc':
          'Allow Notification Vault to access and save your notifications. This is the core feature of the app.',
      'biometricPermission': 'Biometric Lock',
      'biometricPermissionDesc':
          'Protect your notification history with fingerprint or face recognition. You can enable this later in Settings.',
      'optional': 'Optional',
      'continueToApp': 'Continue to App',

      // Home
      'homeTitle': 'Notification Vault',
      'searchHint': 'Search by app name, title, or message...',
      'clearSearch': 'Clear',
      'noNotifications': 'No notifications yet',
      'noNotificationsDesc':
          'Grant notification permission to start saving your notifications.',
      'noCategoryNotifications': 'No {category} notifications',
      'pullToRefresh': 'Pull to refresh',

      // Categories
      'all': 'All',
      'important': 'Important',
      'otp': 'OTP',
      'banking': 'Banking',
      'social': 'Social',
      'shopping': 'Shopping',
      'calls': 'Calls',
      'promotions': 'Promotions',
      'other': 'Other',

      // Actions
      'copy': 'Copy',
      'share': 'Share',
      'delete': 'Delete',
      'pin': 'Pin',
      'unpin': 'Unpin',
      'markRead': 'Mark as Read',
      'markUnread': 'Mark as Unread',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'save': 'Save',
      'open': 'Open',

      // Detail Screen
      'detailsTitle': 'Notification Details',
      'extractedOTP': 'Extracted OTP',
      'otpCode': 'OTP Code',
      'copyOTP': 'Copy OTP',
      'noMessage': 'No message content',

      // Filters
      'filterTitle': 'Filter Notifications',
      'categories': 'Categories',
      'applyFilter': 'Apply Filter',

      // Analytics
      'analyticsTitle': 'Analytics',
      'total': 'Total',
      'unread': 'Unread',
      'byCategory': 'By Category',
      'byApp': 'By App',
      'noCategoryData': 'No category data available',
      'noAppData': 'No app data available',
      'topApps': 'Top Apps',

      // Export
      'exportTitle': 'Export Data',
      'exportDesc':
          'Export your notification history to CSV or PDF format for backup or record-keeping.',
      'exportCSV': 'Export as CSV',
      'exportCSVDesc': 'Spreadsheet format, good for data analysis',
      'exportPDF': 'Export as PDF',
      'exportPDFDesc': 'Readable format, good for printing',
      'exportOTP': 'Export OTPs Only',
      'exportOTPDesc': 'CSV with only notifications containing OTPs',
      'lastExport': 'Last Export',
      'openFile': 'Open File',
      'exportSuccess': 'Exported successfully',
      'exportFailed': 'Failed to export',
      'noOTPToExport': 'No OTP notifications found to export',
      'exportedCount': 'Exported {count} OTP notifications to CSV',

      // Settings
      'settingsTitle': 'Settings',
      'general': 'General',
      'security': 'Security',
      'dataManagement': 'Data Management',
      'about': 'About',
      'retentionPeriod': 'Retention Period',
      'keepNotificationsFor': 'Keep notifications for {days} days',
      'appLock': 'App Lock',
      'lockEnabled': 'Lock enabled with PIN/Biometric',
      'lockDisabled': 'Protect your notifications with a PIN or biometric lock',
      'clearOldNotifications': 'Clear Old Notifications',
      'clearOldDesc':
          'Delete notifications older than {days} days. This cannot be undone.',
      'clearAllHistory': 'Clear All History',
      'clearAllDesc':
          'Delete all notifications permanently. This cannot be undone.',
      'setUpPin': 'Set up PIN',
      'enterPin': 'Enter 4-6 digit PIN',
      'confirmPin': 'Confirm PIN',
      'pinMismatch': 'PINs do not match or too short',
      'pinSetSuccess': 'PIN set successfully',
      'deleteAll': 'Delete All',
      'version': 'Version',
      'copyright': '© 2024 Notification Vault. All rights reserved.',

      // Errors
      'error': 'Error',
      'permissionRequired': 'Permission Required',
      'permissionDenied': 'Notification permission is required to capture notifications.',
      'openSettings': 'Open Settings',
      'databaseError': 'Database error occurred',
      'exportError': 'Failed to export data',
      'unknownError': 'An unknown error occurred',

      // Time
      'justNow': 'Just now',
      'minAgo': '{minutes} min ago',
      'hourAgo': '{hours} hour ago',
      'hoursAgo': '{hours} hours ago',
      'dayAgo': '{days} day ago',
      'daysAgo': '{days} days ago',
      'today': 'Today',
      'yesterday': 'Yesterday',
    },
    'hi': {
      // App
      'appName': 'नोटिफिकेशन वॉल्ट',
      'appVersion': 'वर्जन 1.0.0',

      // Onboarding
      'onboardingTitle1': 'सुरक्षित नोटिफिकेशन हिस्टरी',
      'onboardingDesc1':
          'कभी भी महत्वपूर्ण नोटिफिकेशन न ढूंढें। सभी नोटिफिकेशन आपके डिवाइस पर सुरक्षित रूप से सहेजे जाते हैं।',
      'onboardingTitle2': 'स्मार्ट सर्च & फ़िल्टर',
      'onboardingDesc2':
          'ऐप, श्रेणी, या कीवर्ड्स के साथ शक्तिशाली सर्च और फ़िल्टरिंग विकल्पों से कोई भी नोटिफिकेशन तुरंत खोजें।',
      'onboardingTitle3': 'महत्वपूर्ण मार्क करें',
      'onboardingDesc3':
          'महत्वपूर्ण नोटिफिकेशन को पिन करें और आपको ज़रूरत पड़ने पर आसानी से एक्सेस करने के लिए व्यवस्थित करें।',
      'onboardingTitle4': 'अनुसंधान & विश्लेषण',
      'onboardingDesc4':
          'अपने नोटिफिकेशन पैटर्न के बारे में विस्तृत विश्लेषण प्राप्त करें और देखें कि किन ऐप्स सबसे ज़्यादा अलर्ट भेजते हैं।',
      'next': 'अगला',
      'getStarted': 'शुरू करें',
      'skip': 'स्किप',

      // Permissions
      'permissionsTitle': 'आवश्यक अनुमतियाँ',
      'permissionsDesc':
          'हमें इन अनुमतियों की आवश्यकता है ताकि हम आपको बेहतarin नोटिफिकेशन मैनेजमेंट अनुभव प्रदान कर सकें।',
      'notificationPermission': 'नोटिफिकेशन एक्सेस',
      'notificationPermissionDesc':
          'नोटिफिकेशन वॉल्ट को अपने नोटिफिकेशन तक पहुंचने और सहेजने की अनुमति दें। यह ऐप की मुख्य विशेषता है।',
      'biometricPermission': 'बायोमेट्रिक लॉक',
      'biometricPermissionDesc':
          'फ़िंगरप्रिंट या फ़ेस रिकग्निशन के साथ अपनी नोटिफिकेशन हिस्टरी सुरक्षित करें। आप इसे सेटिंग्स में बाद में सक्षम कर सकते हैं।',
      'optional': 'वैकल्पिक',
      'continueToApp': 'ऐप पर जाएं',

      // Home
      'homeTitle': 'नोटिफिकेशन वॉल्ट',
      'searchHint': 'ऐप नाम, शीर्षक, या संदेश के साथ सर्च करें...',
      'clearSearch': 'साफ़ करें',
      'noNotifications': 'अभी तक कोई नोटिफिकेशन नहीं',
      'noNotificationsDesc':
          'नोटिफिकेशन सहेजना शुरू करने के लिए नोटिफिकेशन अनुमति दें।',
      'noCategoryNotifications': 'कोई {category} नोटिफिकेशन नहीं',
      'pullToRefresh': 'रिफ्रेश करने के लिए खींचें',

      // Categories
      'all': 'सभी',
      'important': 'महत्वपूर्ण',
      'otp': 'ओटीपी',
      'banking': 'बैंकिंग',
      'social': 'सोशल',
      'shopping': 'शॉपिंग',
      'calls': 'कॉल्स',
      'promotions': 'प्रोमोशन',
      'other': 'अन्य',

      // Actions
      'copy': 'कॉपी करें',
      'share': 'शेयर करें',
      'delete': 'डिलीट करें',
      'pin': 'पिन करें',
      'unpin': 'अनपिन करें',
      'markRead': 'पढ़ा हुआ मार्क करें',
      'markUnread': 'अपढ़ा मार्क करें',
      'cancel': 'रद्द करें',
      'confirm': 'पुष्टि करें',
      'save': 'सहेजें',
      'open': 'खोलें',

      // Detail Screen
      'detailsTitle': 'नोटिफिकेशन विवरण',
      'extractedOTP': 'निकाला गया OTP',
      'otpCode': 'OTP कोड',
      'copyOTP': 'OTP कॉपी करें',
      'noMessage': 'कोई संदेश सामग्री नहीं',

      // Filters
      'filterTitle': 'नोटिफिकेशन फ़िल्टर करें',
      'categories': 'श्रेणियाँ',
      'applyFilter': 'फ़िल्टर लागू करें',

      // Analytics
      'analyticsTitle': 'विश्लेषण',
      'total': 'कुल',
      'unread': 'अपढ़ा',
      'byCategory': 'श्रेणी के अनुसार',
      'byApp': 'ऐप के अनुसार',
      'noCategoryData': 'कोई श्रेणी डेटा उपलब्ध नहीं',
      'noAppData': 'कोई ऐप डेटा उपलब्ध नहीं',
      'topApps': 'टॉप ऐप्स',

      // Export
      'exportTitle': 'डेटा निर्यात करें',
      'exportDesc':
          'अपने नोटिफिकेशन हिस्टरी को CSV या PDF फ़ॉर्मेट में निर्यात करें बैकअप या रिकॉर्ड-रखरखाव के लिए।',
      'exportCSV': 'CSV के रूप में निर्यात करें',
      'exportCSVDesc': 'स्प्रेडशीट फ़ॉर्मेट, डेटा विश्लेषण के लिए अच्छा',
      'exportPDF': 'PDF के रूप में निर्यात करें',
      'exportPDFDesc': 'पढ़ने योग्य फ़ॉर्मेट, प्रिंटिंग के लिए अच्छा',
      'exportOTP': 'केवल OTP निर्यात करें',
      'exportOTPDesc': 'CSV केवल उन नोटिफिकेशन्स के साथ जिनमें OTP हैं',
      'lastExport': 'आखिरी निर्यात',
      'openFile': 'फ़ाइल खोलें',
      'exportSuccess': 'सफलतापूर्वक निर्यात किया गया',
      'exportFailed': 'निर्यात करने में विफ़ल',
      'noOTPToExport': 'निर्यात करने के लिए कोई OTP नोटिफिकेशन नहीं मिला',
      'exportedCount': '{count} OTP नोटिफिकेशन्स CSV में निर्यात किए गए',

      // Settings
      'settingsTitle': 'सेटिंग्स',
      'general': 'सामान्य',
      'security': 'सुरक्षा',
      'dataManagement': 'डेटा प्रबंधन',
      'about': 'जάνकारी',
      'retentionPeriod': 'रिटेंशन अवधि',
      'keepNotificationsFor': '{days} दिनों तक नोटिफिकेशन रखें',
      'appLock': 'ऐप लॉक',
      'lockEnabled': 'PIN/बायोमेट्रिक के साथ लॉक सक्षम',
      'lockDisabled': 'PIN या बायोमेट्रिक लॉक से अपनी नोटिफिकेशन सुरक्षित करें',
      'clearOldNotifications': 'पुराने नोटिफिकेशन हटाएं',
      'clearOldDesc':
          '{days} दिनों से पुराने नोटिफिकेशन डिलीट करें। यह बदलाव पूर्ववत लाया नहीं जा सकता।',
      'clearAllHistory': 'सभी हिस्ट्री हटाएं',
      'clearAllDesc':
          'सभी नोटिफिकेशन स्थायी रूप से डिलीट करें। यह बदलाव पूर्ववत लाया नहीं जा सकता।',
      'setUpPin': 'पिन सेट करें',
      'enterPin': '4-6 डिजिट पिन दर्ज करें',
      'confirmPin': 'पिन की पुष्टि करें',
      'pinMismatch': 'पिन मैच नहीं होते या बहुत छोटे हैं',
      'pinSetSuccess': 'पिन सफलतापूर्वक सेट किया गया',
      'deleteAll': 'सभी डिलीट करें',
      'version': 'वर्जन',
      'copyright': '© 2024 नोटिफिकेशन वॉल्ट। सर्वाधिकार सुरक्षित।',

      // Errors
      'error': 'त्रुटि',
      'permissionRequired': 'अनुमति आवश्यक',
      'permissionDenied': 'नोटिफिकेशन पकड़ने के लिए अनुमति आवश्यक है।',
      'openSettings': 'सेटिंग्स खोलें',
      'databaseError': 'डेटाबेस त्रुटि हुई',
      'exportError': 'डेटा निर्यात करने में विफ़ल',
      'unknownError': 'एक अज्ञात त्रुटि हुई',

      // Time
      'justNow': 'अभी अभी',
      'minAgo': '{minutes} मिनट पहले',
      'hourAgo': '{hours} घंटे पहले',
      'hoursAgo': '{hours} घंटे पहले',
      'dayAgo': '{days} दिन पहले',
      'daysAgo': '{days} दिन पहले',
      'today': 'आज',
      'yesterday': 'कल',
    },
  };

  String get appName => _localizedValues[locale.languageCode]?['appName'] ??
      _localizedValues['en']!['appName']!;

  String get appVersion => _localizedValues[locale.languageCode]?['appVersion'] ??
      _localizedValues['en']!['appVersion']!;

  String get onboardingTitle1 =>
      _localizedValues[locale.languageCode]?['onboardingTitle1'] ??
          _localizedValues['en']!['onboardingTitle1']!;
  String get onboardingDesc1 =>
      _localizedValues[locale.languageCode]?['onboardingDesc1'] ??
          _localizedValues['en']!['onboardingDesc1']!;
  String get onboardingTitle2 =>
      _localizedValues[locale.languageCode]?['onboardingTitle2'] ??
          _localizedValues['en']!['onboardingTitle2']!;
  String get onboardingDesc2 =>
      _localizedValues[locale.languageCode]?['onboardingDesc2'] ??
          _localizedValues['en']!['onboardingDesc2']!;
  String get onboardingTitle3 =>
      _localizedValues[locale.languageCode]?['onboardingTitle3'] ??
          _localizedValues['en']!['onboardingTitle3']!;
  String get onboardingDesc3 =>
      _localizedValues[locale.languageCode]?['onboardingDesc3'] ??
          _localizedValues['en']!['onboardingDesc3']!;
  String get onboardingTitle4 =>
      _localizedValues[locale.languageCode]?['onboardingTitle4'] ??
          _localizedValues['en']!['onboardingTitle4']!;
  String get onboardingDesc4 =>
      _localizedValues[locale.languageCode]?['onboardingDesc4'] ??
          _localizedValues['en']!['onboardingDesc4']!;

  String get next => _localizedValues[locale.languageCode]?['next'] ??
      _localizedValues['en']!['next']!;
  String get getStarted => _localizedValues[locale.languageCode]?['getStarted'] ??
      _localizedValues['en']!['getStarted']!;
  String get skip => _localizedValues[locale.languageCode]?['skip'] ??
      _localizedValues['en']!['skip']!;

  String get permissionsTitle =>
      _localizedValues[locale.languageCode]?['permissionsTitle'] ??
          _localizedValues['en']!['permissionsTitle']!;
  String get permissionsDesc =>
      _localizedValues[locale.languageCode]?['permissionsDesc'] ??
          _localizedValues['en']!['permissionsDesc']!;
  String get notificationPermission =>
      _localizedValues[locale.languageCode]?['notificationPermission'] ??
          _localizedValues['en']!['notificationPermission']!;
  String get notificationPermissionDesc =>
      _localizedValues[locale.languageCode]?['notificationPermissionDesc'] ??
          _localizedValues['en']!['notificationPermissionDesc']!;
  String get biometricPermission =>
      _localizedValues[locale.languageCode]?['biometricPermission'] ??
          _localizedValues['en']!['biometricPermission']!;
  String get biometricPermissionDesc =>
      _localizedValues[locale.languageCode]?['biometricPermissionDesc'] ??
          _localizedValues['en']!['biometricPermissionDesc']!;
  String get optional => _localizedValues[locale.languageCode]?['optional'] ??
      _localizedValues['en']!['optional']!;
  String get continueToApp => _localizedValues[locale.languageCode]?['continueToApp'] ??
      _localizedValues['en']!['continueToApp']!;

  String get homeTitle => _localizedValues[locale.languageCode]?['homeTitle'] ??
      _localizedValues['en']!['homeTitle']!;
  String get searchHint => _localizedValues[locale.languageCode]?['searchHint'] ??
      _localizedValues['en']!['searchHint']!;
  String get clearSearch => _localizedValues[locale.languageCode]?['clearSearch'] ??
      _localizedValues['en']!['clearSearch']!;
  String get noNotifications =>
      _localizedValues[locale.languageCode]?['noNotifications'] ??
          _localizedValues['en']!['noNotifications']!;
  String get noNotificationsDesc =>
      _localizedValues[locale.languageCode]?['noNotificationsDesc'] ??
          _localizedValues['en']!['noNotificationsDesc']!;
  String noCategoryNotifications(String category) =>
      (_localizedValues[locale.languageCode]?['noCategoryNotifications'] ??
              _localizedValues['en']!['noCategoryNotifications']!)
          .replaceAll('{category}', category);
  String get pullToRefresh =>
      _localizedValues[locale.languageCode]?['pullToRefresh'] ??
          _localizedValues['en']!['pullToRefresh']!;

  String get all => _localizedValues[locale.languageCode]?['all'] ??
      _localizedValues['en']!['all']!;
  String get important => _localizedValues[locale.languageCode]?['important'] ??
      _localizedValues['en']!['important']!;
  String get otp => _localizedValues[locale.languageCode]?['otp'] ??
      _localizedValues['en']!['otp']!;
  String get banking => _localizedValues[locale.languageCode]?['banking'] ??
      _localizedValues['en']!['banking']!;
  String get social => _localizedValues[locale.languageCode]?['social'] ??
      _localizedValues['en']!['social']!;
  String get shopping => _localizedValues[locale.languageCode]?['shopping'] ??
      _localizedValues['en']!['shopping']!;
  String get calls => _localizedValues[locale.languageCode]?['calls'] ??
      _localizedValues['en']!['calls']!;
  String get promotions =>
      _localizedValues[locale.languageCode]?['promotions'] ??
          _localizedValues['en']!['promotions']!;
  String get other => _localizedValues[locale.languageCode]?['other'] ??
      _localizedValues['en']!['other']!;

  String get copy => _localizedValues[locale.languageCode]?['copy'] ??
      _localizedValues['en']!['copy']!;
  String get share => _localizedValues[locale.languageCode]?['share'] ??
      _localizedValues['en']!['share']!;
  String get delete => _localizedValues[locale.languageCode]?['delete'] ??
      _localizedValues['en']!['delete']!;
  String get pin => _localizedValues[locale.languageCode]?['pin'] ??
      _localizedValues['en']!['pin']!;
  String get unpin => _localizedValues[locale.languageCode]?['unpin'] ??
      _localizedValues['en']!['unpin']!;
  String get markRead => _localizedValues[locale.languageCode]?['markRead'] ??
      _localizedValues['en']!['markRead']!;
  String get markUnread =>
      _localizedValues[locale.languageCode]?['markUnread'] ??
          _localizedValues['en']!['markUnread']!;
  String get cancel => _localizedValues[locale.languageCode]?['cancel'] ??
      _localizedValues['en']!['cancel']!;
  String get confirm => _localizedValues[locale.languageCode]?['confirm'] ??
      _localizedValues['en']!['confirm']!;
  String get save => _localizedValues[locale.languageCode]?['save'] ??
      _localizedValues['en']!['save']!;
  String get open => _localizedValues[locale.languageCode]?['open'] ??
      _localizedValues['en']!['open']!;

  String get detailsTitle =>
      _localizedValues[locale.languageCode]?['detailsTitle'] ??
          _localizedValues['en']!['detailsTitle']!;
  String get extractedOTP =>
      _localizedValues[locale.languageCode]?['extractedOTP'] ??
          _localizedValues['en']!['extractedOTP']!;
  String get otpCode => _localizedValues[locale.languageCode]?['otpCode'] ??
      _localizedValues['en']!['otpCode']!;
  String get copyOTP => _localizedValues[locale.languageCode]?['copyOTP'] ??
      _localizedValues['en']!['copyOTP']!;
  String get noMessage =>
      _localizedValues[locale.languageCode]?['noMessage'] ??
          _localizedValues['en']!['noMessage']!;

  String get filterTitle =>
      _localizedValues[locale.languageCode]?['filterTitle'] ??
          _localizedValues['en']!['filterTitle']!;
  String get categories => _localizedValues[locale.languageCode]?['categories'] ??
      _localizedValues['en']!['categories']!;
  String get applyFilter =>
      _localizedValues[locale.languageCode]?['applyFilter'] ??
          _localizedValues['en']!['applyFilter']!;

  String get analyticsTitle =>
      _localizedValues[locale.languageCode]?['analyticsTitle'] ??
          _localizedValues['en']!['analyticsTitle']!;
  String get total => _localizedValues[locale.languageCode]?['total'] ??
      _localizedValues['en']!['total']!;
  String get unread => _localizedValues[locale.languageCode]?['unread'] ??
      _localizedValues['en']!['unread']!;
  String get byCategory =>
      _localizedValues[locale.languageCode]?['byCategory'] ??
          _localizedValues['en']!['byCategory']!;
  String get byApp => _localizedValues[locale.languageCode]?['byApp'] ??
      _localizedValues['en']!['byApp']!;
  String get noCategoryData =>
      _localizedValues[locale.languageCode]?['noCategoryData'] ??
          _localizedValues['en']!['noCategoryData']!;
  String get noAppData =>
      _localizedValues[locale.languageCode]?['noAppData'] ??
          _localizedValues['en']!['noAppData']!;
  String get topApps => _localizedValues[locale.languageCode]?['topApps'] ??
      _localizedValues['en']!['topApps']!;

  String get exportTitle =>
      _localizedValues[locale.languageCode]?['exportTitle'] ??
          _localizedValues['en']!['exportTitle']!;
  String get exportDesc =>
      _localizedValues[locale.languageCode]?['exportDesc'] ??
          _localizedValues['en']!['exportDesc']!;
  String get exportCSV =>
      _localizedValues[locale.languageCode]?['exportCSV'] ??
          _localizedValues['en']!['exportCSV']!;
  String get exportCSVDesc =>
      _localizedValues[locale.languageCode]?['exportCSVDesc'] ??
          _localizedValues['en']!['exportCSVDesc']!;
  String get exportPDF =>
      _localizedValues[locale.languageCode]?['exportPDF'] ??
          _localizedValues['en']!['exportPDF']!;
  String get exportPDFDesc =>
      _localizedValues[locale.languageCode]?['exportPDFDesc'] ??
          _localizedValues['en']!['exportPDFDesc']!;
  String get exportOTP =>
      _localizedValues[locale.languageCode]?['exportOTP'] ??
          _localizedValues['en']!['exportOTP']!;
  String get exportOTPDesc =>
      _localizedValues[locale.languageCode]?['exportOTPDesc'] ??
          _localizedValues['en']!['exportOTPDesc']!;
  String get lastExport =>
      _localizedValues[locale.languageCode]?['lastExport'] ??
          _localizedValues['en']!['lastExport']!;
  String get openFile => _localizedValues[locale.languageCode]?['openFile'] ??
      _localizedValues['en']!['openFile']!;
  String get exportSuccess =>
      _localizedValues[locale.languageCode]?['exportSuccess'] ??
          _localizedValues['en']!['exportSuccess']!;
  String get exportFailed =>
      _localizedValues[locale.languageCode]?['exportFailed'] ??
          _localizedValues['en']!['exportFailed']!;
  String get noOTPToExport =>
      _localizedValues[locale.languageCode]?['noOTPToExport'] ??
          _localizedValues['en']!['noOTPToExport']!;
  String exportedCount(String count) =>
      (_localizedValues[locale.languageCode]?['exportedCount'] ??
              _localizedValues['en']!['exportedCount']!)
          .replaceAll('{count}', count);

  String get settingsTitle =>
      _localizedValues[locale.languageCode]?['settingsTitle'] ??
          _localizedValues['en']!['settingsTitle']!;
  String get general => _localizedValues[locale.languageCode]?['general'] ??
      _localizedValues['en']!['general']!;
  String get security => _localizedValues[locale.languageCode]?['security'] ??
      _localizedValues['en']!['security']!;
  String get dataManagement =>
      _localizedValues[locale.languageCode]?['dataManagement'] ??
          _localizedValues['en']!['dataManagement']!;
  String get about => _localizedValues[locale.languageCode]?['about'] ??
      _localizedValues['en']!['about']!;
  String get retentionPeriod =>
      _localizedValues[locale.languageCode]?['retentionPeriod'] ??
          _localizedValues['en']!['retentionPeriod']!;
  String keepNotificationsFor(String days) =>
      (_localizedValues[locale.languageCode]?['keepNotificationsFor'] ??
              _localizedValues['en']!['keepNotificationsFor']!)
          .replaceAll('{days}', days);
  String get appLock => _localizedValues[locale.languageCode]?['appLock'] ??
      _localizedValues['en']!['appLock']!;
  String get lockEnabled =>
      _localizedValues[locale.languageCode]?['lockEnabled'] ??
          _localizedValues['en']!['lockEnabled']!;
  String get lockDisabled =>
      _localizedValues[locale.languageCode]?['lockDisabled'] ??
          _localizedValues['en']!['lockDisabled']!;
  String get clearOldNotifications =>
      _localizedValues[locale.languageCode]?['clearOldNotifications'] ??
          _localizedValues['en']!['clearOldNotifications']!;
  String clearOldDesc(String days) =>
      (_localizedValues[locale.languageCode]?['clearOldDesc'] ??
              _localizedValues['en']!['clearOldDesc']!)
          .replaceAll('{days}', days);
  String get clearAllHistory =>
      _localizedValues[locale.languageCode]?['clearAllHistory'] ??
          _localizedValues['en']!['clearAllHistory']!;
  String get clearAllDesc =>
      _localizedValues[locale.languageCode]?['clearAllDesc'] ??
          _localizedValues['en']!['clearAllDesc']!;
  String get setUpPin => _localizedValues[locale.languageCode]?['setUpPin'] ??
      _localizedValues['en']!['setUpPin']!;
  String get enterPin => _localizedValues[locale.languageCode]?['enterPin'] ??
      _localizedValues['en']!['enterPin']!;
  String get confirmPin =>
      _localizedValues[locale.languageCode]?['confirmPin'] ??
          _localizedValues['en']!['confirmPin']!;
  String get pinMismatch =>
      _localizedValues[locale.languageCode]?['pinMismatch'] ??
          _localizedValues['en']!['pinMismatch']!;
  String get pinSetSuccess =>
      _localizedValues[locale.languageCode]?['pinSetSuccess'] ??
          _localizedValues['en']!['pinSetSuccess']!;
  String get deleteAll => _localizedValues[locale.languageCode]?['deleteAll'] ??
      _localizedValues['en']!['deleteAll']!;
  String get version => _localizedValues[locale.languageCode]?['version'] ??
      _localizedValues['en']!['version']!;
  String get copyright =>
      _localizedValues[locale.languageCode]?['copyright'] ??
          _localizedValues['en']!['copyright']!;

  String get error => _localizedValues[locale.languageCode]?['error'] ??
      _localizedValues['en']!['error']!;
  String get permissionRequired =>
      _localizedValues[locale.languageCode]?['permissionRequired'] ??
          _localizedValues['en']!['permissionRequired']!;
  String get permissionDenied =>
      _localizedValues[locale.languageCode]?['permissionDenied'] ??
          _localizedValues['en']!['permissionDenied']!;
  String get openSettings =>
      _localizedValues[locale.languageCode]?['openSettings'] ??
          _localizedValues['en']!['openSettings']!;
  String get databaseError =>
      _localizedValues[locale.languageCode]?['databaseError'] ??
          _localizedValues['en']!['databaseError']!;
  String get exportError =>
      _localizedValues[locale.languageCode]?['exportError'] ??
          _localizedValues['en']!['exportError']!;
  String get unknownError =>
      _localizedValues[locale.languageCode]?['unknownError'] ??
          _localizedValues['en']!['unknownError']!;

  String get justNow => _localizedValues[locale.languageCode]?['justNow'] ??
      _localizedValues['en']!['justNow']!;
  String minAgo(int minutes) =>
      (_localizedValues[locale.languageCode]?['minAgo'] ??
              _localizedValues['en']!['minAgo']!)
          .replaceAll('{minutes}', minutes.toString());
  String hourAgo(int hours) =>
      (_localizedValues[locale.languageCode]?['hourAgo'] ??
              _localizedValues['en']!['hourAgo']!)
          .replaceAll('{hours}', hours.toString());
  String hoursAgo(int hours) =>
      (_localizedValues[locale.languageCode]?['hoursAgo'] ??
              _localizedValues['en']!['hoursAgo']!)
          .replaceAll('{hours}', hours.toString());
  String dayAgo(int days) =>
      (_localizedValues[locale.languageCode]?['dayAgo'] ??
              _localizedValues['en']!['dayAgo']!)
          .replaceAll('{days}', days.toString());
  String daysAgo(int days) =>
      (_localizedValues[locale.languageCode]?['daysAgo'] ??
              _localizedValues['en']!['daysAgo']!)
          .replaceAll('{days}', days.toString());
  String get today => _localizedValues[locale.languageCode]?['today'] ??
      _localizedValues['en']!['today']!;
  String get yesterday =>
      _localizedValues[locale.languageCode]?['yesterday'] ??
          _localizedValues['en']!['yesterday']!;
}
