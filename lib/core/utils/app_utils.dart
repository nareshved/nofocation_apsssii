import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppUtils {
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  static final DateFormat _dateFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _fullDateFormat = DateFormat('dd MMM yyyy, HH:mm');

  /// Format time relative to now (e.g., "2 min ago", "1 hour ago")
  static String getRelativeTime(DateTime timestamp) {
    final now = DateTime.now();
    final diff = now.difference(timestamp);

    if (diff.inMinutes < 1) {
      return 'Just now';
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes} min ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    } else {
      return _dateFormat.format(timestamp);
    }
  }

  /// Format timestamp for display
  static String formatTimestamp(DateTime timestamp, {bool showTime = true}) {
    final now = DateTime.now();
    final isToday = timestamp.day == now.day &&
        timestamp.month == now.month &&
        timestamp.year == now.year;

    final isYesterday = DateTime(now.year, now.month, now.day - 1)
        .difference(timestamp)
        .inHours == 24;

    if (isToday) {
      return showTime ? _timeFormat.format(timestamp) : 'Today';
    } else if (isYesterday) {
      return showTime ? 'Yesterday, ${_timeFormat.format(timestamp)}' : 'Yesterday';
    } else {
      return showTime ? _fullDateFormat.format(timestamp) : _dateFormat.format(timestamp);
    }
  }

  /// Get section header based on date
  static String getSectionHeader(DateTime timestamp) {
    final now = DateTime.now();
    final isToday = timestamp.day == now.day &&
        timestamp.month == now.month &&
        timestamp.year == now.year;

    final isYesterday = DateTime(now.year, now.month, now.day - 1)
        .difference(timestamp)
        .inHours == 24;

    if (isToday) {
      return 'Today';
    } else if (isYesterday) {
      return 'Yesterday';
    } else if (timestamp.year == now.year) {
      return DateFormat('MMMM dd').format(timestamp);
    } else {
      return DateFormat('MMMM dd, yyyy').format(timestamp);
    }
  }

  /// Truncate text to fit within a maximum length
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// Capitalize first letter of each string in list
  static String capitalizeWords(String text) {
    if (text.isEmpty) return text;
    final words = text.split(' ');
    final capitalized = words.map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
    return capitalized;
  }

  /// Get category icon
  static IconData getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'otp':
        return Icons.message;
      case 'banking':
        return Icons.account_balance;
      case 'social':
        return Icons.people;
      case 'shopping':
        return Icons.shopping_bag;
      case 'calls':
        return Icons.phone;
      case 'promotions':
        return Icons.local_offer;
      default:
        return Icons.notifications;
    }
  }
}

