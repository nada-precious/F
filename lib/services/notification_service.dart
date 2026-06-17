import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    final android = AndroidInitializationSettings('@mipmap/ic_launcher');
    final ios = DarwinInitializationSettings();
    final settings = InitializationSettings(android: android, iOS: ios);
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (details) async {},
    );
  }

  static Future<void> showReminder(String title, String body) async {
    final androidDetails = AndroidNotificationDetails(
      'zikr_reminder',
      'Zikr reminders',
      channelDescription: 'Daily reminder to complete zikr',
      importance: Importance.high,
      priority: Priority.high,
    );
    final iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);
    await _plugin.show(
      id: 0,
      title: title,
      body: body,
      notificationDetails: details,
      payload: 'zikr_reminder',
    );
  }

  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }
}
