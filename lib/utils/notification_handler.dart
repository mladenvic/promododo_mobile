import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationHandler {
  static final NotificationHandler _instance = NotificationHandler._internal();
  factory NotificationHandler() => _instance;
  NotificationHandler._internal();

  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    // Skip local notifications on web as flutter_local_notifications is not supported
    if (kIsWeb) {
      debugPrint('Local notifications are not supported on web. Using browser notifications instead.');
      _isInitialized = true;
      return;
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    _isInitialized = true;
  }

  void _onNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null) {
      // Handle notification tap
      debugPrint('Notification tapped with payload: $payload');
      // TODO: Navigate based on payload
    }
  }

  Future<void> showNotification(RemoteMessage message) async {
    if (kIsWeb) {
      debugPrint('Web notification: ${message.notification?.title} - ${message.notification?.body}');
      // On web, Firebase Cloud Messaging handles notifications automatically
      return;
    }

    const androidDetails = AndroidNotificationDetails(
      'promo_dodo_channel',
      'Promo Dodo Notifications',
      channelDescription: 'Notifications for flash sales and deals',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'Promo Dodo',
      message.notification?.body ?? 'New notification',
      details,
      payload: message.data.toString(),
    );
  }

  Future<void> showLocalNotification({
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    if (kIsWeb) {
      debugPrint('Web local notification: $title - $body');
      // On web, we could use the browser Notification API here if needed
      return;
    }

    const androidDetails = AndroidNotificationDetails(
      'promo_dodo_channel',
      'Promo Dodo Notifications',
      channelDescription: 'Notifications for flash sales and deals',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
      payload: payload?.toString(),
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    Map<String, String>? payload,
  }) async {
    if (kIsWeb) {
      debugPrint('Web scheduled notification: $title at $scheduledTime');
      // Scheduled notifications not supported on web
      return;
    }

    const androidDetails = AndroidNotificationDetails(
      'promo_dodo_scheduled',
      'Scheduled Notifications',
      channelDescription: 'Scheduled notifications for ending sales',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.zonedSchedule(
      id,
      title,
      body,
      _convertToTZDateTime(scheduledTime),
      details,
      payload: payload?.toString(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> cancelNotification(int id) async {
    if (kIsWeb) return;
    await _localNotifications.cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    if (kIsWeb) return;
    await _localNotifications.cancelAll();
  }

  // Helper method to convert DateTime to TZDateTime
  dynamic _convertToTZDateTime(DateTime dateTime) {
    // This would need the timezone package for proper implementation
    // For now, returning the DateTime as-is
    return dateTime;
  }
}