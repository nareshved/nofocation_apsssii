import 'package:flutter/material.dart';
import 'package:nofocation_apsssii/core/theme/app_theme.dart';
import 'package:nofocation_apsssii/data/models/notification_model.dart';
import 'package:nofocation_apsssii/data/local_db/notification_db.dart';
import 'package:nofocation_apsssii/services/export_service.dart';
import 'package:nofocation_apsssii/services/lock_service.dart';
import 'package:open_filex/open_filex.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final NotificationDatabase _database = NotificationDatabase();
  final ExportService _exportService = ExportService();
  final LockService _lockService = LockService();

  bool _isLoading = false;
  String? _lastExportedPath;
  String? _exportError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('Export Data'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Export Options',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Export your notification history to CSV or PDF format for backup or record-keeping.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Export Buttons
                  _buildExportButton(
                    icon: Icons.table_chart,
                    title: 'Export as CSV',
                    subtitle: 'Spreadsheet format, good for data analysis',
                    color: AppTheme.success,
                    onTap: () => _exportData(format: 'csv'),
                  ),
                  const SizedBox(height: 16),
                  _buildExportButton(
                    icon: Icons.picture_as_pdf,
                    title: 'Export as PDF',
                    subtitle: 'Readable format, good for printing',
                    color: AppTheme.error,
                    onTap: () => _exportData(format: 'pdf'),
                  ),
                  const SizedBox(height: 16),
                  _buildExportButton(
                    icon: Icons.code,
                    title: 'Export OTPs Only',
                    subtitle: 'CSV with only notifications containing OTPs',
                    color: AppTheme.warning,
                    onTap: () => _exportOTPData(),
                  ),

                  const SizedBox(height: 32),

                  // Last Export Info
                  if (_lastExportedPath != null) ...[
                    const Text(
                      'Last Export',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: AppTheme.glassmorphismDecoration,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _lastExportedPath!.split('/').last,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppTheme.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _lastExportedPath!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                await OpenFilex.open(_lastExportedPath!);
                              },
                              icon: const Icon(Icons.open_in_new, size: 18),
                              label: const Text('Open File'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.primaryColor,
                                side: const BorderSide(color: AppTheme.primaryColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Error message
                  if (_exportError != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.error.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: AppTheme.error),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _exportError!,
                              style: const TextStyle(
                                color: AppTheme.error,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildExportButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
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
            Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _exportData({required String format}) async {
    setState(() {
      _isLoading = true;
      _exportError = null;
    });

    try {
      final notifications = await _database.getAllNotifications();
      String filePath;

      if (format == 'csv') {
        filePath = await _exportService.exportToCSV(notifications);
      } else {
        filePath = await _exportService.exportToPDF(notifications);
      }

      setState(() {
        _lastExportedPath = filePath;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Exported to ${format.toUpperCase()} successfully'),
            backgroundColor: AppTheme.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _exportError = 'Failed to export: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _exportOTPData() async {
    setState(() {
      _isLoading = true;
      _exportError = null;
    });

    try {
      final notifications = await _database.getAllNotifications();
      final otpNotifications = notifications
          .where((n) => n.otpExtracted != null)
          .toList();

      if (otpNotifications.isEmpty) {
        setState(() {
          _exportError = 'No OTP notifications found to export';
          _isLoading = false;
        });
        return;
      }

      final filePath = await _exportService.exportToCSV(otpNotifications);

      setState(() {
        _lastExportedPath = filePath;
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Exported ${otpNotifications.length} OTP notifications to CSV'),
            backgroundColor: AppTheme.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _exportError = 'Failed to export: $e';
        _isLoading = false;
      });
    }
  }
}
