import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/notification_model.dart';
import '../../services/otp_extractor_service.dart';

class NotificationDatabase {
  static const String _dbName = 'notification_vault.db';
  static const int _dbVersion = 1;
  static final NotificationDatabase _instance = NotificationDatabase._internal();
  factory NotificationDatabase() => _instance;
  NotificationDatabase._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        package_name TEXT NOT NULL,
        app_name TEXT NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        category TEXT NOT NULL,
        is_pinned INTEGER DEFAULT 0,
        is_read INTEGER DEFAULT 0,
        otp_extracted TEXT,
        search_keywords TEXT
      )
    ''');

    // Create indexes for faster queries
    await db.execute('CREATE INDEX idx_timestamp ON notifications(timestamp)');
    await db.execute('CREATE INDEX idx_category ON notifications(category)');
    await db.execute('CREATE INDEX idx_pinned ON notifications(is_pinned)');
    await db.execute('CREATE INDEX idx_package ON notifications(package_name)');
    await db.execute('CREATE INDEX idx_search ON notifications(search_keywords)');
  }

  // CRUD Operations
  Future<void> saveNotification(NotificationModel notification) async {
    final db = await database;

    // Generate search keywords if not already generated
    notification.generateSearchKeywords();

    // Extract OTP if not already extracted (for backward compatibility)
    if (notification.otpExtracted == null) {
      final otpResult = OTPExtractorService.extractOTPWithContext(
        notification.title,
        notification.message,
      );
      if (otpResult['otp'] != null) {
        notification.otpExtracted = otpResult['otp'];
      }
    }

    await db.insert(
      'notifications',
      notification.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<NotificationModel>> getAllNotifications() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'notifications',
      orderBy: 'timestamp DESC',
    );

    return List.generate(maps.length, (i) {
      return NotificationModel.fromMap(maps[i]);
    });
  }

  Future<List<NotificationModel>> getPinnedNotifications() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'notifications',
      where: 'is_pinned = ?',
      whereArgs: [1],
      orderBy: 'timestamp DESC',
    );

    return List.generate(maps.length, (i) {
      return NotificationModel.fromMap(maps[i]);
    });
  }

  Future<List<NotificationModel>> getNotificationsByCategory(String category) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'notifications',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'timestamp DESC',
    );

    return List.generate(maps.length, (i) {
      return NotificationModel.fromMap(maps[i]);
    });
  }

  Future<List<NotificationModel>> searchNotifications(String query) async {
    final db = await database;
    final lowerQuery = '%${query.toLowerCase()}%';
    final List<Map<String, dynamic>> maps = await db.query(
      'notifications',
      where: 'search_keywords LIKE ?',
      whereArgs: [lowerQuery],
      orderBy: 'timestamp DESC',
    );

    return List.generate(maps.length, (i) {
      return NotificationModel.fromMap(maps[i]);
    });
  }

  Future<void> togglePinNotification(int id) async {
    final db = await database;
    final notification = await getNotificationById(id);
    if (notification != null) {
      await db.update(
        'notifications',
        {'is_pinned': notification.isPinned ? 0 : 1},
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }

  Future<void> markAsRead(int id) async {
    final db = await database;
    await db.update(
      'notifications',
      {'is_read': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteNotification(int id) async {
    final db = await database;
    await db.delete(
      'notifications',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteAllNotifications() async {
    final db = await database;
    await db.delete('notifications');
  }

  Future<void> deleteNotificationsByApp(String packageName) async {
    final db = await database;
    await db.delete(
      'notifications',
      where: 'package_name = ?',
      whereArgs: [packageName],
    );
  }

  Future<void> deleteOldNotifications(int daysOld) async {
    final db = await database;
    final cutoffDate = DateTime.now().subtract(Duration(days: daysOld));
    final cutoffTimestamp = cutoffDate.millisecondsSinceEpoch;

    await db.delete(
      'notifications',
      where: 'timestamp < ?',
      whereArgs: [cutoffTimestamp],
    );
  }

  Future<NotificationModel?> getNotificationById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'notifications',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return NotificationModel.fromMap(maps.first);
    }
    return null;
  }

  Future<int> getTotalNotificationCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) FROM notifications');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<int> getUnreadCount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM notifications WHERE is_read = 0'
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<Map<String, int>> getNotificationStatsByApp() async {
    final db = await database;
    final List<Map<String, dynamic>> results = await db.rawQuery('''
      SELECT app_name, COUNT(*) as count
      FROM notifications
      GROUP BY app_name
      ORDER BY count DESC
    ''');

    final Map<String, int> stats = {};
    for (final row in results) {
      stats[row['app_name'] as String] = row['count'] as int;
    }
    return stats;
  }

  Future<Map<String, int>> getNotificationStatsByCategory() async {
    final db = await database;
    final List<Map<String, dynamic>> results = await db.rawQuery('''
      SELECT category, COUNT(*) as count
      FROM notifications
      GROUP BY category
      ORDER BY count DESC
    ''');

    final Map<String, int> stats = {};
    for (final row in results) {
      stats[row['category'] as String] = row['count'] as int;
    }
    return stats;
  }

  Future<void> cleanupOldNotifications() async {
    // Keep notifications for 30 days by default
    await deleteOldNotifications(30);
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
