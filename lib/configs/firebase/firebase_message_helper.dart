import 'dart:async';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jecpoapp/configs/firebase/local_notification_service.dart';
import 'package:jecpoapp/core/constants/AppConstants.dart';
import 'package:jecpoapp/core/utils/app_context/app_context.dart';
import 'package:jecpoapp/firebase_options.dart';

class FirebaseMessageHelper {

  static final FirebaseMessageHelper _instance =
      FirebaseMessageHelper._internal();

  factory FirebaseMessageHelper() {
    return _instance;
  }

  FirebaseMessageHelper._internal();

  Future<void> initializeFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    if(Platform.isIOS){
      FirebaseMessaging.instance.getAPNSToken().then((token) {
        AppConstants.FCM_TOKEN = token!;
      });
    }else{
      FirebaseMessaging.instance.getToken().then((token) {
        AppConstants.FCM_TOKEN = token!;
      });
    }
    FirebaseMessaging.instance.onTokenRefresh.listen((event) async {
      AppConstants.FCM_TOKEN = await FirebaseMessaging.instance.getToken() ?? '';
    });

    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      badge: true,
      alert: true,
      sound: true,
    );

    await _firebaseMessagingRequestPermission();

    FirebaseMessaging.instance.getInitialMessage().then(
      (RemoteMessage? message) {
        debugPrint("FirebaseMessaging.instance.getInitialMessage $message");
        if (message != null) {
          debugPrint("New Notification");
        }
      },
    );

    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) {
        print("FirebaseMessaging.onMessageOpenedApp.listen");
      },
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("onMessage ${message.data}");
      //NotificationData item = NotificationData.fromJson(message.data);
      final navigatorKey = GlobalContext.navigatorKey;
      String? currentPath;
      navigatorKey.currentState?.popUntil((route) {
        currentPath = route.settings.name;
        return true;
      });
      // if(item.notificationType == 'message_screen'){
      //   if(currentPath == ChatScreen.id){
      //     int unReadCount = int.tryParse(item.unreadNotificationCount) ?? 0;
      //     globalBloc.updateUnReadCount(unReadCount);
      //     return;
      //   }
      // }
      if(Platform.isAndroid){
        handleOtherNotifications(message);
      }
    });
  }

  handleOtherNotifications(RemoteMessage message) {
    try {
      LocalNotificationService.createAndDisplayNotification(message);
    } catch (e) {
      LocalNotificationService.createAndDisplayNotification(message);
    }
  }

  Future<void> _firebaseMessagingRequestPermission() async {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {

  print(
      "firebaseMessagingBackgroundHandler ${message.data} : ${message.notification}");
}

