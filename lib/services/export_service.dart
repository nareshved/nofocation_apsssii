import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:csv/csv.dart';
import '../data/models/notification_model.dart';

class ExportService {
  /// Export notifications to CSV
  Future<String> exportToCSV(List<NotificationModel> notifications) async {
    final List<List<String>> csvData = [
      // Header row
      ['ID', 'App Name', 'Package Name', 'Title', 'Message', 'Timestamp', 'Category', 'Is Pinned', 'Is Read', 'OTP Extracted'],
    ];

    // Data rows
    for (final notification in notifications) {
      csvData.add([
        notification.id?.toString() ?? '',
        notification.appName,
        notification.packageName,
        notification.title,
        notification.message,
        notification.timestamp.toIso8601String(),
        notification.category,
        notification.isPinned ? 'Yes' : 'No',
        notification.isRead ? 'Yes' : 'No',
        notification.otpExtracted ?? '',
      ]);
    }

    final csvString = ListToCsvConverter().convert(csvData);

    // Save to file
    final directory = await getApplicationDocumentsDirectory();
    final fileName = 'notification_export_${DateTime.now().millisecondsSinceEpoch}.csv';
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(csvString);

    return file.path;
  }

  /// Export notifications to PDF
  Future<String> exportToPDF(List<NotificationModel> notifications) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text('Notification Export'),
              ),
              pw.Header(
                level: 1,
                child: pw.Text('Generated: ${DateTime.now()}'),
              ),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['App', 'Title', 'Message', 'Time', 'Category'],
                data: notifications.map((notification) {
                  return [
                    notification.appName,
                    notification.title,
                    notification.message,
                    '${notification.timestamp.day}/${notification.timestamp.month}/${notification.timestamp.year}',
                    notification.category,
                  ];
                }).toList(),
                headerStyle: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                ),
                cellHeight: 40,
                cellAlignments: {
                  0: pw.Alignment.centerLeft,
                  1: pw.Alignment.centerLeft,
                  2: pw.Alignment.centerLeft,
                  3: pw.Alignment.centerLeft,
                  4: pw.Alignment.centerLeft,
                },
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'Total Notifications: ${notifications.length}',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final fileName = 'notification_export_${DateTime.now().millisecondsSinceEpoch}.pdf';
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(await pdf.save());

    return file.path;
  }

  /// Export notifications with OTPs only
  Future<String> exportOTPNotifications(List<NotificationModel> notifications) async {
    final otpNotifications = notifications
        .where((n) => n.otpExtracted != null)
        .toList();

    if (otpNotifications.isEmpty) {
      throw Exception('No OTP notifications found');
    }

    return await exportToCSV(otpNotifications);
  }
}
