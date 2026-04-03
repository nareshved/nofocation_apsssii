import 'package:flutter/material.dart';
import 'package:nofocation_apsssii/core/theme/app_theme.dart';
import 'package:nofocation_apsssii/core/constants/app_constants.dart';
import 'package:nofocation_apsssii/data/local_db/notification_db.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final NotificationDatabase _database = NotificationDatabase();
  int _totalNotifications = 0;
  int _unreadCount = 0;
  Map<String, int> _appStats = {};
  Map<String, int> _categoryStats = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final total = await _database.getTotalNotificationCount();
      final unread = await _database.getUnreadCount();
      final appStats = await _database.getNotificationStatsByApp();
      final categoryStats = await _database.getNotificationStatsByCategory();

      setState(() {
        _totalNotifications = total;
        _unreadCount = unread;
        _appStats = appStats;
        _categoryStats = categoryStats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading analytics: $e'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('Analytics'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadStats,
              color: AppTheme.primaryColor,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildSummaryCard(
                            'Total',
                            _totalNotifications.toString(),
                            AppTheme.primaryColor,
                            Icons.notifications,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildSummaryCard(
                            'Unread',
                            _unreadCount.toString(),
                            AppTheme.warning,
                            Icons.markunread,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Category Breakdown
                    const Text(
                      'By Category',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _categoryStats.isEmpty
                        ? _buildEmptyCard('No category data available')
                        : Column(
                            children: _categoryStats.entries
                                .map(
                                  (entry) => _buildStatBar(
                                    entry.key,
                                    entry.value,
                                    _totalNotifications,
                                    _getCategoryColor(entry.key),
                                  ),
                                )
                                .toList(),
                          ),
                    const SizedBox(height: 24),

                    // Top Apps
                    const Text(
                      'Top Apps',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _appStats.isEmpty
                        ? _buildEmptyCard('No app data available')
                        : Column(
                            children: () {
                              final sortedEntries = _appStats.entries.toList()
                                ..sort((a, b) => b.value.compareTo(a.value));
                              return sortedEntries
                                  .take(10)
                                  .map(
                                    (entry) => _buildAppCard(
                                      entry.key,
                                      entry.value,
                                    ),
                                  )
                                  .toList();
                            }(),
                          ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSummaryCard(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassmorphismDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBar(
    String label,
    int value,
    int total,
    Color color,
  ) {
    final percentage = total > 0 ? (value / total) * 100 : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '$value (${percentage.toStringAsFixed(1)}%)',
                style: TextStyle(
                  fontSize: 14,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: AppTheme.surfaceLight,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard(String appName, int count) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.glassmorphismDecoration,
      child: Row(
        children: [
          Expanded(
            child: Text(
              appName,
              style: const TextStyle(
                fontSize: 15,
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.glassmorphismDecoration,
      child: Text(
        message,
        style: const TextStyle(
          fontSize: 14,
          color: AppTheme.textSecondary,
        ),
        textAlign: TextAlign.center,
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
}
