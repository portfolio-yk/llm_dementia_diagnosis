import 'package:dependent/core/base/util/local_notification.dart';
import 'package:dependent/data/viewmodel/bottom_navigation_provider.dart';
import 'package:dependent/data/viewmodel/test_provider.dart';
import 'package:dependent/data/service/fcm.dart';
import 'package:dependent/data/viewmodel/message_provider.dart';
import 'package:dependent/firebase_options.dart';
import 'package:dependent/stt.dart';
import 'package:dependent/ui/home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FlutterLocalNotification.init();
  FlutterLocalNotification.requestNotificationPermission();
  Fcm.initialize();

  SpeechConversation.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(
              create: (BuildContext context) => MessageProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => TestProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => BottomNavigationProvider()),
        ],
        child: Home(),
      ),
    );
  }
}

