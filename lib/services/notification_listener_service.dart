import 'dart:async';
import 'package:flutter/services.dart';
import '../data/models/notification_model.dart';
import '../services/otp_extractor_service.dart';

class NotificationListenerService {
  static const MethodChannel _channel =
      MethodChannel('notification_vault/notifications');

  final Function(NotificationModel) onNotificationReceived;
  StreamSubscription<dynamic>? _subscription;

  NotificationListenerService({required this.onNotificationReceived}) {
    _initializeListener();
  }

  Future<void> _initializeListener() async {
    try {
      // Set up the method call handler for incoming notifications
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'onNotificationPosted') {
          final Map<dynamic, dynamic> notificationMap =
              call.arguments as Map<dynamic, dynamic>;
          await _processNotification(notificationMap);
        }
      });

      // Start the native notification listener service
      await _channel.invokeMethod('startListening');
    } catch (e) {
      // ignore: avoid_print
      print('Error initializing notification listener: $e');
    }
  }

  Future<void> _processNotification(Map<dynamic, dynamic> notificationMap) async {
    try {
      final packageName = notificationMap['packageName'] as String;
      final appName = notificationMap['appName'] as String? ?? packageName;
      final title = notificationMap['title'] as String? ?? '';
      final message = notificationMap['message'] as String? ?? '';
      final timestamp = notificationMap['timestamp'] as int? ??
          DateTime.now().millisecondsSinceEpoch;

      // Determine category based on app name and content
      final category = _determineCategory(packageName, title, message);

      // Extract OTP if present
      final otpExtracted = OTPExtractorService.extractOTPWithContext(title, message);

      final notification = NotificationModel(
        packageName: packageName,
        appName: appName,
        title: title,
        message: message,
        timestamp: DateTime.fromMillisecondsSinceEpoch(timestamp),
        category: category,
        isPinned: false,
        isRead: false,
        otpExtracted: otpExtracted['otp'],
      );

      // Generate search keywords
      notification.generateSearchKeywords();

      // Call the callback
      onNotificationReceived(notification);
    } catch (e) {
      // ignore: avoid_print
      print('Error processing notification: $e');
    }
  }

  String _determineCategory(String packageName, String title, String message) {
    final combinedText = '${title.toLowerCase()} ${message.toLowerCase()}';

    // Banking-related apps and keywords
    if (packageName.contains('bank') ||
        packageName.contains('pay') ||
        packageName.contains('upi') ||
        combinedText.contains('transaction') ||
        combinedText.contains('debit') ||
        combinedText.contains('credit') ||
        combinedText.contains('balance') ||
        combinedText.contains('account')) {
      return 'Banking';
    }

    // OTP detection
    if (combinedText.contains('otp') ||
        combinedText.contains('verification code') ||
        combinedText.contains('verify') ||
        _containsOTP(message)) {
      return 'OTP';
    }

    // Social media
    if (packageName.contains('whatsapp') ||
        packageName.contains('instagram') ||
        packageName.contains('facebook') ||
        packageName.contains('twitter') ||
        packageName.contains('telegram')) {
      return 'Social';
    }

    // Shopping
    if (packageName.contains('amazon') ||
        packageName.contains('flipkart') ||
        packageName.contains('myntra') ||
        packageName.contains('shopping') ||
        combinedText.contains('order') ||
        combinedText.contains('delivery')) {
      return 'Shopping';
    }

    // Calls
    if (packageName.contains('phone') ||
        packageName.contains('call') ||
        packageName.contains('dialer')) {
      return 'Calls';
    }

    // Promotions/Marketing
    if (combinedText.contains('sale') ||
        combinedText.contains('offer') ||
        combinedText.contains('discount') ||
        combinedText.contains('promotion') ||
        combinedText.contains('spam')) {
      return 'Promotions';
    }

    return 'Other';
  }

  bool _containsOTP(String text) {
    // Check for 4-6 digit numbers
    final regex = RegExp(r'\b\d{4,6}\b');
    return regex.hasMatch(text);
  }

  Future<bool> isPermissionGranted() async {
    try {
      return await _channel.invokeMethod('isPermissionGranted');
    } catch (e) {
      return false;
    }
  }

  Future<void> requestPermission() async {
    try {
      await _channel.invokeMethod('requestPermission');
    } catch (e) {
      // ignore: avoid_print
      print('Error requesting permission: $e');
    }
  }

  Future<void> stopListening() async {
    try {
      await _channel.invokeMethod('stopListening');
    } catch (e) {
      // ignore: avoid_print
      print('Error stopping listener: $e');
    }
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await stopListening();
  }
}
