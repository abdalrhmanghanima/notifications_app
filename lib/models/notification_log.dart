class NotificationLog {
  final String title;
  final String body;
  final DateTime timestamp;
  final int successCount;
  final int failedCount;

  NotificationLog({
    required this.title,
    required this.body,
    required this.timestamp,
    required this.successCount,
    required this.failedCount,
  });
}