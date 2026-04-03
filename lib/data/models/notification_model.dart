class NotificationModel {
  int? id;
  String packageName;
  String appName;
  String title;
  String message;
  DateTime timestamp;
  String category;
  bool isPinned;
  bool isRead;
  String? otpExtracted;
  String? searchKeywords;

  NotificationModel({
    this.id,
    required this.packageName,
    required this.appName,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.category,
    this.isPinned = false,
    this.isRead = false,
    this.otpExtracted,
    this.searchKeywords,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'package_name': packageName,
      'app_name': appName,
      'title': title,
      'message': message,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'category': category,
      'is_pinned': isPinned ? 1 : 0,
      'is_read': isRead ? 1 : 0,
      'otp_extracted': otpExtracted,
      'search_keywords': searchKeywords,
    };
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'],
      packageName: map['package_name'],
      appName: map['app_name'],
      title: map['title'],
      message: map['message'],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      category: map['category'],
      isPinned: map['is_pinned'] == 1,
      isRead: map['is_read'] == 1,
      otpExtracted: map['otp_extracted'],
      searchKeywords: map['search_keywords'],
    );
  }

  // Generate search keywords for faster searching
  void generateSearchKeywords() {
    final keywords = <String>[];
    keywords.add(appName.toLowerCase());
    keywords.add(packageName.toLowerCase());
    if (title.isNotEmpty) {
      keywords.addAll(title.toLowerCase().split(' '));
    }
    if (message.isNotEmpty) {
      keywords.addAll(message.toLowerCase().split(' '));
    }
    searchKeywords = keywords.join(' ');
  }

  NotificationModel copyWith({
    int? id,
    String? packageName,
    String? appName,
    String? title,
    String? message,
    DateTime? timestamp,
    String? category,
    bool? isPinned,
    bool? isRead,
    String? otpExtracted,
    String? searchKeywords,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      packageName: packageName ?? this.packageName,
      appName: appName ?? this.appName,
      title: title ?? this.title,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      category: category ?? this.category,
      isPinned: isPinned ?? this.isPinned,
      isRead: isRead ?? this.isRead,
      otpExtracted: otpExtracted ?? this.otpExtracted,
      searchKeywords: searchKeywords ?? this.searchKeywords,
    );
  }
}
