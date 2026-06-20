import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:jecpoapp/configs/firebase/notification_nav_service.dart';

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse) {
  print("notificationTapBackground");
  // handle action
}

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
        requestSoundPermission: true,
        requestBadgePermission: true,
        requestAlertPermission: true);
    const InitializationSettings initializationSettings =
    InitializationSettings(android: android, iOS: ios);
    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (str) {
        Map<String, dynamic> data = json.decode(str.payload!);
        NotificationNavService.initService(data);
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static void createAndDisplayNotification(RemoteMessage message) async {
    try {
      NotificationDetails notificationDetails = NotificationDetails(
          android: AndroidNotificationDetails(
              'Jecpo App', 'Jecpo App Notification',
              importance: Importance.max,
              playSound: true,
              channelDescription: 'description',
              icon: 'drawable/app_logo',
              styleInformation: BigTextStyleInformation(message.notification?.body ?? ''),
              priority: Priority.high),
          iOS: const DarwinNotificationDetails());

      await _notificationsPlugin.show(
        1,
        message.notification?.title, // message.data['title'],
        message.notification?.body,// message.data['body'],
        notificationDetails,
        payload: json.encode(message.data),
      );
      // int unReadCount = int.tryParse(message.data['unread_notification_count'] ?? '0') ?? 0;
      // int unReadMessageCount = int.tryParse(message.data['unread_message_count'] ?? '0') ?? 0;
      //  globalBloc.updateUnReadCount(unReadCount);
      //  globalBloc.updateUnReadMessageCount(unReadMessageCount);
    } on Exception catch (e) {
      print(e);
    }
  }
}
