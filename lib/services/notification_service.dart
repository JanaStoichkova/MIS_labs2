import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _local =
  FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'default_notification_channel_id',
    'Recipe Notifications',
    description: 'FCM + local notifications for recipe reminders',
    importance: Importance.high,
  );

  @pragma('vm:entry-point')
  static Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    // Intentionally empty.
    // For normal "notification" payload messages, Android will display them when app is backgrounded.
    // Only add Firebase.initializeApp here if you plan to process data-only messages in background. [web:122]
  }

  static Future<void> initialize() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _local.initialize(initSettings);

    await _local
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel); // channel required on Android 8+ [web:117]

    await _local
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission(); // Android 13+ runtime permission [web:117][web:128]

    await _messaging.requestPermission(alert: true, badge: true, sound: true); // iOS permission flow [web:122]

    final token = await _messaging.getToken();
    debugPrint('FCM token: $token');

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final n = message.notification;
      if (n == null) return;

      await _local.show(
        n.hashCode,
        n.title ?? 'Recipe App',
        n.body ?? 'Open the app to see today’s recipe!',
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'default_notification_channel_id',
            'Recipe Notifications',
            channelDescription: 'FCM + local notifications for recipe reminders',
            importance: Importance.high,
            priority: Priority.high,
            color: Colors.greenAccent,
          ),
        ),
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification opened app: ${message.messageId}');
    });
  }
}
