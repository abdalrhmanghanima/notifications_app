import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'firebase_helper.dart';

class NotificationResult {
  final int successCount;
  final int failedCount;

  NotificationResult({
    required this.successCount,
    required this.failedCount,
  });
}

class NotificationService {
  final FlutterLocalNotificationsPlugin _localNotifications;
  final FirebaseMessaging _firebaseMessaging;

  NotificationService()  : _localNotifications = FlutterLocalNotificationsPlugin(),
        _firebaseMessaging = FirebaseMessaging.instance;

  Future<String?> initialize() async {
    // Initialize local notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await _localNotifications.initialize(initSettings);

    // Request permissions
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Get FCM token
    final token = await _firebaseMessaging.getToken();

    // Listen for foreground messages
    FirebaseMessaging.onMessage.listen((message) {
      _showLocalNotification(message);

    });
    print('token---------------------');
    print(token);

    return token;
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'default_channel_id',
      'Default Channel',
      channelDescription: 'Channel for default notifications',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: false,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      0,
      message.notification?.title ?? 'Notification Title',
      message.notification?.body ?? 'Notification Body',
      notificationDetails,
      payload: 'notification_payload',
    );
  }

  Future<void> sendNotification(
      String token,
      String title,
      String body,
      ) async {
    await FirebaseHelper.sendNotification(token, title, body);
  }

  Future<NotificationResult> sendNotificationToMultiple(
      List<String> tokens,
      String title,
      String body,
      ) async {
    int successCount = 0;
    int failCount = 0;

    for (String token in tokens) {
      try {
        await sendNotification(token, title, body);
        successCount++;
      } catch (e) {
        failCount++;
        debugPrint('Failed to send notification to $token: $e');
      }
    }

    return NotificationResult(
      successCount: successCount,
      failedCount: failCount,
    );
  }

  void dispose() {

  }
}