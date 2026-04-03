import 'package:flutter_test/flutter_test.dart';
import 'package:nofocation_apsssii/services/demo_data_service.dart';
import 'package:nofocation_apsssii/data/local_db/notification_db.dart';

void main() {
  group('DemoDataService Tests', () {
    late DemoDataService demoService;
    late NotificationDatabase database;

    setUp(() async {
      database = NotificationDatabase();
      demoService = DemoDataService();
    });

    test('generateDemoNotifications creates correct count', () async {
      // Arrange
      await database.deleteAllNotifications();

      // Act
      await demoService.generateDemoNotifications(count: 20);

      // Assert
      final count = await database.getTotalNotificationCount();
      expect(count, 20);
    });

    test('generateDemoNotifications creates valid notifications', () async {
      // Arrange
      await database.deleteAllNotifications();

      // Act
      await demoService.generateDemoNotifications(count: 5);
      final notifications = await database.getAllNotifications();

      // Assert
      expect(notifications.length, 5);
      for (final notification in notifications) {
        expect(notification.id, isNotNull);
        expect(notification.appName, isNotEmpty);
        expect(notification.packageName, isNotEmpty);
        expect(notification.title, isNotEmpty);
        expect(notification.message, isNotEmpty);
        expect(notification.category, isNotEmpty);
        expect(['OTP', 'Banking', 'Social', 'Shopping', 'Calls', 'Promotions', 'Other'])
            .contains(notification.category);
      }
    });

    test('generateOTPDemoNotifications creates OTP notifications', () async {
      // Arrange
      await database.deleteAllNotifications();

      // Act
      await demoService.generateOTPDemoNotifications();
      final notifications = await database.getAllNotifications();

      // Assert
      expect(notifications.length, 5);
      for (final notification in notifications) {
        expect(notification.category, 'OTP');
        expect(notification.otpExtracted, isNull); // OTP not extracted yet
      }
    });

    test('clearDemoData removes all notifications', () async {
      // Arrange
      await demoService.generateDemoNotifications(count: 10);
      final beforeCount = await database.getTotalNotificationCount();
      expect(beforeCount, greaterThan(0));

      // Act
      await demoService.clearDemoData();

      // Assert
      final afterCount = await database.getTotalNotificationCount();
      expect(afterCount, 0);
    });

    test('Demo notifications have correct categories', () async {
      // Arrange
      await database.deleteAllNotifications();

      // Act
      await demoService.generateDemoNotifications(count: 28);
      final notifications = await database.getAllNotifications();
      final categories = notifications.map((n) => n.category).toSet();

      // Assert - Should have multiple categories
      expect(categories.length, greaterThan(1));
      expect(categories.contains('Social'), isTrue);
      expect(categories.contains('Banking'), isTrue);
      expect(categories.contains('Shopping'), isTrue);
    });

    test('Demo notifications have varied timestamps', () async {
      // Arrange
      await database.deleteAllNotifications();

      // Act
      await demoService.generateDemoNotifications(count: 10);
      final notifications = await database.getAllNotifications();

      // Assert - Not all timestamps should be the same
      final timestamps = notifications.map((n) => n.timestamp.millisecondsSinceEpoch).toSet();
      expect(timestamps.length, greaterThan(1));
    });

    tearDown(() async {
      await database.close();
    });
  });
}
