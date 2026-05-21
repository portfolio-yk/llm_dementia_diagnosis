import 'dart:convert';

import 'package:dependent/core/base/util/local_notification.dart';
import 'package:dependent/data/service/tts.dart';
import 'package:dependent/firebase_options.dart';
import 'package:dependent/stt.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("백그라운드 메시지 처리.. ${message.notification!.body!}");
}

class Fcm {
  static late final Fcm _instance;
  static Fcm get instance => _instance;

  bool isMessageListen = false;

  static initialize() {
    _instance = Fcm();
    Fcm.instance.initializeNotification();
    Fcm.instance.getMyDeviceToken();
  }

  AndroidNotificationChannel androidNotificationChannel =
    const AndroidNotificationChannel(
      'high_importance_channel', // 임의의 id
      'High Importance Notifications', // 설정에 보일 채널명
      importance: Importance.max,
    );





  void initializeNotification() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? initialMessage) {
      print('initialMessage data: ${initialMessage?.data}');
      //TODO 이벤트처리
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('onMessageOpenedApp data: ${message.data}');
      //TODO 이벤트처리
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      RemoteNotification? notification = message.notification;
      if (notification != null) {
        final body = jsonDecode(notification.body.toString());
        FlutterLocalNotification.showNotification(
            title:notification.title ?? "알람",
            body: body["text"] ?? "메세지"
        );

        await Tts().speak(body["text"] ?? "메세지");
        if(isMessageListen == false) {
          isMessageListen = true;
          await SpeechConversation().start(body["talkID"]);
          isMessageListen = false;
        }

      }
    });

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void getMyDeviceToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    print("내 디바이스 토큰: $token");
  }
}