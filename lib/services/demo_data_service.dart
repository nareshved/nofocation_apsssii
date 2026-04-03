import '../data/local_db/notification_db.dart';
import '../data/models/notification_model.dart';

class DemoDataService {
  final NotificationDatabase _database = NotificationDatabase();

  /// Generate demo notifications for testing
  Future<void> generateDemoNotifications({int count = 50}) async {
    final now = DateTime.now();

    // Sample data
    final apps = [
      {'name': 'WhatsApp', 'package': 'com.whatsapp', 'category': 'Social'},
      {'name': 'Google Pay', 'package': 'com.google.android.apps.nbu.paisa.user', 'category': 'Banking'},
      {'name': 'Amazon', 'package': 'com.amazon.mshop', 'category': 'Shopping'},
      {'name': 'Instagram', 'package': 'com.instagram.android', 'category': 'Social'},
      {'name': 'Flipkart', 'package': 'com.flipkart.android', 'category': 'Shopping'},
      {'name': 'Phone', 'package': 'com.android.server.telecom', 'category': 'Calls'},
      {'name': 'Bank', 'package': 'com.hdfcbank.android', 'category': 'Banking'},
      {'name': 'Promo App', 'package': 'com.sales.app', 'category': 'Promotions'},
    ];

    final titles = {
      'Social': [
        'John: Hey, how are you?',
        'New message ingroup',
        'Jane sent a photo',
        'WhatsApp call missed',
      ],
      'Banking': [
        'Transaction successful',
        'Debit card used for ₹2,500',
        'Your account balance',
        'UPI payment received',
        'OTP for transaction: 123456',
      ],
      'Shopping': [
        'Order shipped!',
        'Your package is out for delivery',
        'Flash sale ending soon!',
        'Price drop on wishlist item',
      ],
      'Calls': [
        'Missed call from Mom',
        'Unknown caller',
        'Voicemail received',
      ],
      'Promotions': [
        '50% OFF - Today Only!',
        'Flash Sale starts in 1 hour',
        'Your cart is waiting',
        'Exclusive offer for you',
      ],
    };

    for (int i = 0; i < count; i++) {
      final app = apps[i % apps.length];
      final appCategory = app['category'] as String;
      final titleList = titles[appCategory] ?? titles['Other']!;
      final title = titleList[i % titleList.length];

      // Generate message
      String message = '';
      if (appCategory == 'Banking' && title.contains('OTP')) {
        message = 'Your verification code is 123456. Do not share with anyone.';
      } else if (appCategory == 'Shopping') {
        message = 'Track your order #ORD${i + 1000} for latest updates on delivery.';
      } else if (appCategory == 'Social') {
        message = 'This is a sample notification message from ${app['name']}.';
      } else {
        message = 'Notification content for ${app['name']}. Tap to view details.';
      }

      // Random time within last 7 days
      final randomDays = i % 7;
      final randomHours = i % 24;
      final timestamp = now.subtract(
        Duration(days: randomDays, hours: randomHours, minutes: i % 60),
      );

      final notification = NotificationModel(
        id: null,
        packageName: app['package'] as String,
        appName: app['name'] as String,
        title: title,
        message: message,
        timestamp: timestamp,
        category: appCategory,
        isPinned: i < 5, // First 5 are pinned
        isRead: i > 10,
        otpExtracted: null,
        searchKeywords: null,
      );

      await _database.saveNotification(notification);
    }
  }

  /// Clear all demo data
  Future<void> clearDemoData() async {
    await _database.deleteAllNotifications();
  }

  /// Generate OTP test notifications
  Future<void> generateOTPDemoNotifications() async {
    final now = DateTime.now();
    final otpApps = [
      {'name': 'SMS', 'package': 'com.android.mms'},
      {'name': 'Google', 'package': 'com.google.android.gms'},
      {'name': 'Facebook', 'package': 'com.facebook.katana'},
    ];

    final otpMessages = [
      'Your OTP is 123456. Valid for 10 minutes.',
      'Verification code: 987654',
      'Use 456789 to verify your account',
      'OTP: 258369 for login',
    ];

    for (int i = 0; i < 5; i++) {
      final app = otpApps[i % otpApps.length];
      final message = otpMessages[i % otpMessages.length];

      final notification = NotificationModel(
        packageName: app['package'] as String,
        appName: app['name'] as String,
        title: 'Verification Code',
        message: message,
        timestamp: now.subtract(Duration(hours: i)),
        category: 'OTP',
        isPinned: false,
        isRead: false,
      );

      await _database.saveNotification(notification);
    }
  }
}
