import 'package:flutter/material.dart';
import 'package:nofocation_apsssii/core/theme/app_theme.dart';
import 'package:nofocation_apsssii/core/constants/app_constants.dart';
import 'package:nofocation_apsssii/core/utils/app_utils.dart';
import 'package:nofocation_apsssii/data/models/notification_model.dart';
import 'package:nofocation_apsssii/data/local_db/notification_db.dart';
import 'package:nofocation_apsssii/features/notifications/notification_detail_screen.dart';
import 'package:nofocation_apsssii/features/notifications/notification_search_screen.dart';
import 'package:nofocation_apsssii/features/notifications/notification_filter_screen.dart';
import 'package:nofocation_apsssii/features/analytics/analytics_screen.dart';
import 'package:nofocation_apsssii/features/export/export_screen.dart';
import 'package:nofocation_apsssii/features/settings/settings_screen.dart';
import 'package:nofocation_apsssii/services/notification_listener_service.dart';

class NotificationHomeScreen extends StatefulWidget {
  const NotificationHomeScreen({super.key});

  @override
  State<NotificationHomeScreen> createState() => _NotificationHomeScreenState();
}

class _NotificationHomeScreenState extends State<NotificationHomeScreen> {
  final NotificationDatabase _database = NotificationDatabase();
  late final NotificationListenerService _notificationListener;

  List<NotificationModel> _notifications = [];
  List<NotificationModel> _filteredNotifications = [];
  String _selectedCategory = AppConstants.categoryAll;
  bool _isLoading = true;
  int _unreadCount = 0;
  NotificationModel? _lastDeletedNotification;

  @override
  void initState() {
    super.initState();
    _notificationListener = NotificationListenerService(
      onNotificationReceived: _onNotificationReceived,
    );
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    setState(() {
      _isLoading = true;
    });

    final notifications = await _database.getAllNotifications();
    final unreadCount = await _database.getUnreadCount();

    setState(() {
      _notifications = notifications;
      _unreadCount = unreadCount;
      _applyFilter();
      _isLoading = false;
    });
  }

  void _onNotificationReceived(NotificationModel notification) async {
    await _database.saveNotification(notification);
    await _loadNotifications();
  }

  void _applyFilter() {
    setState(() {
      if (_selectedCategory == AppConstants.categoryAll) {
        _filteredNotifications = _notifications;
      } else if (_selectedCategory == AppConstants.categoryImportant) {
        _filteredNotifications = _notifications
            .where((n) => n.isPinned)
            .toList();
      } else if (_selectedCategory == AppConstants.categoryOTP) {
        _filteredNotifications = _notifications
            .where((n) => n.category == 'OTP' || n.otpExtracted != null)
            .toList();
      } else {
        _filteredNotifications = _notifications
            .where((n) => n.category == _selectedCategory)
            .toList();
      }
    });
  }

  void _onCategoryChanged(String category) {
    setState(() {
      _selectedCategory = category;
      _applyFilter();
    });
  }

  Future<void> _togglePin(int id) async {
    await _database.togglePinNotification(id);
    await _loadNotifications();
  }

  Future<void> _deleteNotification(int id, NotificationModel? notification) async {
    final deletedNotification = notification ??
        (await _database.getNotificationById(id));
    if (deletedNotification != null) {
      _lastDeletedNotification = deletedNotification;
    }
    await _database.deleteNotification(id);
    await _loadNotifications();
  }

  Future<void> _restoreLastDeleted() async {
    if (_lastDeletedNotification != null) {
      await _database.saveNotification(_lastDeletedNotification!);
      _lastDeletedNotification = null;
      await _loadNotifications();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('Notification Vault'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationSearchScreen(),
                    ),
                  );
                },
              ),
              if (_unreadCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: AppTheme.error,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_unreadCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationFilterScreen(),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'analytics':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnalyticsScreen(),
                    ),
                  );
                  break;
                case 'export':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ExportScreen(),
                    ),
                  );
                  break;
                case 'settings':
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsScreen(),
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'analytics',
                child: Row(
                  children: [
                    Icon(Icons.analytics, size: 20),
                    SizedBox(width: 12),
                    Text('Analytics'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.upload, size: 20),
                    SizedBox(width: 12),
                    Text('Export'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, size: 20),
                    SizedBox(width: 12),
                    Text('Settings'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            )
          : _filteredNotifications.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: () => _loadNotifications(),
                  color: AppTheme.primaryColor,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final notification = _filteredNotifications[index];
                      return _buildNotificationCard(notification);
                    },
                  ),
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off,
            size: 80,
            color: AppTheme.textSecondary.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedCategory == AppConstants.categoryAll
                ? 'No notifications yet'
                : 'No $_selectedCategory notifications',
            style: const TextStyle(
              fontSize: 18,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Grant notification permission to start saving your notifications.',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification) {
    final timeString = AppUtils.getRelativeTime(notification.timestamp);
    final categoryColor = _getCategoryColor(notification.category);
    final icon = AppUtils.getCategoryIcon(notification.category);

    return Dismissible(
      key: Key(notification.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppTheme.error,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),
      onDismissed: (direction) async {
        if (notification.id != null) {
          await _deleteNotification(notification.id!, notification);
          if (mounted) {
            final snackBar = SnackBar(
              content: Text('${notification.appName} notification deleted'),
              action: SnackBarAction(
                label: 'Undo',
                onPressed: _restoreLastDeleted,
              ),
              duration: const Duration(seconds: 5),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
      },
      child: GestureDetector(
        onTap: () async {
          if (!notification.isRead) {
            await _database.markAsRead(notification.id!);
            await _loadNotifications();
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NotificationDetailScreen(
                notification: notification,
                onUpdated: _loadNotifications,
              ),
            ),
          );
        },
        onLongPress: () {
          if (notification.id != null) {
            _togglePin(notification.id!);
          }
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: notification.isPinned
                ? AppTheme.primaryColor.withValues(alpha: 0.1)
                : AppTheme.surfaceDark,
            borderRadius: BorderRadius.circular(12),
            border: notification.isPinned
                ? Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.3))
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: categoryColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        icon,
                        color: categoryColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notification.appName,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            notification.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: notification.isPinned
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                              color: notification.isRead
                                  ? AppTheme.textSecondary
                                  : AppTheme.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (notification.otpExtracted != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.success.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: AppTheme.success,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              notification.otpExtracted!,
                              style: const TextStyle(
                                color: AppTheme.success,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                if (notification.message.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    notification.message,
                    style: TextStyle(
                      fontSize: 13,
                      color: notification.isRead
                          ? AppTheme.textSecondary.withOpacity(0.6)
                          : AppTheme.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        if (notification.category != 'Other')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: categoryColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              notification.category,
                              style: TextStyle(
                                fontSize: 11,
                                color: categoryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        const SizedBox(width: 8),
                        Text(
                          timeString,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    if (notification.isPinned)
                      const Icon(
                        Icons.push_pin,
                        color: AppTheme.primaryColor,
                        size: 16,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'otp':
        return AppTheme.error;
      case 'banking':
        return AppTheme.success;
      case 'social':
        return AppTheme.info;
      case 'shopping':
        return AppTheme.warning;
      case 'calls':
        return AppTheme.secondaryColor;
      case 'promotions':
        return AppTheme.accentColor;
      default:
        return AppTheme.textSecondary;
    }
  }

  @override
  void dispose() {
    _notificationListener.dispose();
    super.dispose();
  }
}
