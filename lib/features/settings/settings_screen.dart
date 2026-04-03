import 'package:flutter/material.dart';
import 'package:nofocation_apsssii/core/theme/app_theme.dart';
import 'package:nofocation_apsssii/core/constants/app_constants.dart';
import 'package:nofocation_apsssii/data/local_db/notification_db.dart';
import 'package:nofocation_apsssii/services/lock_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final NotificationDatabase _database = NotificationDatabase();
  final LockService _lockService = LockService();

  int _retentionDays = 30;
  bool _lockEnabled = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    setState(() {
      _isLoading = true;
    });

    final lockEnabled = await _lockService.isLockEnabled();
    final prefs = await SharedPreferences.getInstance();
    final retentionDays = prefs.getInt('retention_days') ?? AppConstants.defaultRetentionDays;

    setState(() {
      _lockEnabled = lockEnabled;
      _retentionDays = retentionDays;
      _isLoading = false;
    });
  }

  Future<void> _clearHistory() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceDark,
        title: const Text(
          'Clear All History',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
        content: const Text(
          'Are you sure you want to delete all notifications? This action cannot be undone.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete All',
              style: TextStyle(color: AppTheme.error),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _database.deleteAllNotifications();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('All notifications deleted'),
            backgroundColor: AppTheme.success,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  Future<void> _clearOldNotifications() async {
    await _database.deleteOldNotifications(_retentionDays);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted notifications older than $_retentionDays days'),
          backgroundColor: AppTheme.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // General Settings
                const Text(
                  'General',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),

                _buildSettingsCard(
                  children: [
                    _buildSettingTile(
                      icon: Icons.storage,
                      title: 'Retention Period',
                      subtitle: 'Keep notifications for $_retentionDays days',
                      trailing: DropdownButton<int>(
                        value: _retentionDays,
                        dropdownColor: AppTheme.surfaceDark,
                        style: const TextStyle(color: AppTheme.textPrimary),
                        items: [7, 14, 30, 60, 90, 180, 365]
                            .map(
                              (days) => DropdownMenuItem(
                                value: days,
                                child: Text('$days days'),
                              ),
                            )
                            .toList(),
                        onChanged: (value) async {
                          if (value != null) {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setInt('retention_days', value);
                            await _database.deleteOldNotifications(value);
                            setState(() {
                              _retentionDays = value;
                            });
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Retention set to $value days'),
                                  backgroundColor: AppTheme.success,
                                ),
                              );
                            }
                          }
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Security Section
                const Text(
                  'Security',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),

                _buildSettingsCard(
                  children: [
                    _buildSettingTile(
                      icon: Icons.lock,
                      title: 'App Lock',
                      subtitle: _lockEnabled
                          ? 'Lock enabled with PIN/Biometric'
                          : 'Protect your notifications with a PIN or biometric lock',
                      trailing: Switch(
                        value: _lockEnabled,
                        onChanged: (value) async {
                          if (value) {
                            // Show PIN setup dialog
                            final pin = await _showPinSetupDialog();
                            if (pin != null) {
                              await _lockService.enableLock(pin);
                              setState(() {
                                _lockEnabled = true;
                              });
                            }
                          } else {
                            await _lockService.disableLock();
                            setState(() {
                              _lockEnabled = false;
                            });
                          }
                        },
                        activeColor: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Data Management
                const Text(
                  'Data Management',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),

                _buildSettingsCard(
                  children: [
                    _buildSettingTile(
                      icon: Icons.delete_sweep,
                      title: 'Clear Old Notifications',
                      subtitle: 'Delete notifications older than $_retentionDays days',
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: _clearOldNotifications,
                        color: AppTheme.error,
                      ),
                    ),
                    const Divider(
                      color: AppTheme.surfaceLight,
                      height: 1,
                    ),
                    _buildSettingTile(
                      icon: Icons.delete_forever,
                      title: 'Clear All History',
                      subtitle: 'Delete all notifications permanently',
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: _clearHistory,
                        color: AppTheme.error,
                      ),
                      isDestructive: true,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // About Section
                const Text(
                  'About',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),

                _buildSettingsCard(
                  children: [
                    _buildSettingTile(
                      icon: Icons.info,
                      title: 'App Version',
                      subtitle: '1.0.0',
                      showArrow: false,
                    ),
                  ],
                ),

                const SizedBox(height: 32),
                Center(
                  child: Text(
                    'Notification Vault\n© 2024 All rights reserved',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      decoration: AppTheme.glassmorphismDecoration,
      child: Column(children: children),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    bool showArrow = true,
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDestructive
                    ? AppTheme.error.withValues(alpha: 0.1)
                    : AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isDestructive ? AppTheme.error : AppTheme.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDestructive
                          ? AppTheme.error
                          : AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else if (showArrow)
              const Icon(
                Icons.arrow_forward_ios,
                color: AppTheme.textSecondary,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }

  Future<String?> _showPinSetupDialog() async {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceDark,
        title: const Text(
          'Set up PIN',
          style: TextStyle(color: AppTheme.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pinController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              style: const TextStyle(color: AppTheme.textPrimary),
              decoration: const InputDecoration(
                hintText: 'Enter 4-6 digit PIN',
                hintStyle: TextStyle(color: AppTheme.textSecondary),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              style: const TextStyle(color: AppTheme.textPrimary),
              decoration: const InputDecoration(
                hintText: 'Confirm PIN',
                hintStyle: TextStyle(color: AppTheme.textSecondary),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (pinController.text == confirmController.text &&
                  pinController.text.length >= 4) {
                Navigator.pop(context, pinController.text);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('PINs do not match or too short'),
                    backgroundColor: AppTheme.error,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
