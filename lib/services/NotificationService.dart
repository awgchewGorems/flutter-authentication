import 'package:flutter/material.dart';

class NotificationService {
  // Singleton pattern
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  /// Show a styled notification using SnackBar
  static void showNotification(
    BuildContext context, {
    required String title,
    required String message,
    required NotificationType type,
    Duration duration = const Duration(seconds: 100),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: _NotificationContent(
          title: title,
          message: message,
          type: type,
        ),
        backgroundColor: _getNotificationColor(type),
        behavior: SnackBarBehavior.floating,
        duration: duration,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  static Color _getNotificationColor(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return Colors.green;
      case NotificationType.error:
        return Colors.red;
      case NotificationType.warning:
        return Colors.orange;
      case NotificationType.info:
        return Colors.blue;
    }
  }
}

enum NotificationType {
  success,
  error,
  warning,
  info,
}

class _NotificationContent extends StatelessWidget {
  final String title;
  final String message;
  final NotificationType type;

  const _NotificationContent({
    required this.title,
    required this.message,
    required this.type,
  });

  IconData _getNotificationIcon() {
    switch (type) {
      case NotificationType.success:
        return Icons.check_circle;
      case NotificationType.error:
        return Icons.error;
      case NotificationType.warning:
        return Icons.warning;
      case NotificationType.info:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(_getNotificationIcon(), color: Colors.white),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
