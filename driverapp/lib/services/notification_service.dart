import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../utils/constants.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  static Future<void> initialize() async {
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(android: androidSettings, iOS: iosSettings);

    await _localNotifications.initialize(settings);

    const androidChannel = AndroidNotificationChannel(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      importance: Importance.high,
    );

    await _localNotifications.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);

    FirebaseMessaging.onMessage.listen((message) {
      _showNotification(
        message.notification?.title ?? 'Bus Update',
        message.notification?.body ?? '',
      );
    });
  }

  static Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  static Future<void> _showNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(0, title, body, details);
  }

  static Future<void> showETANotification(String childName, int minutes) async {
    final now = DateTime.now();
    final hour = now.hour;
    
    if ((hour >= 7 && hour < 9) || (hour >= 14 && hour < 17)) {
      await _showNotification(
        'Bus Arriving Soon',
        'Bus will arrive at $childName\'s stop in $minutes minutes',
      );
    }
  }

  static Future<void> showBusDepartureNotification(String childName) async {
    await _showNotification(
      'Bus Departed',
      'Bus has started from school for $childName',
    );
  }
}
