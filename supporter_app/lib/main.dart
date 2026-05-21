import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supporter_app/viewmodel/alarm_data_provider.dart';
import 'package:supporter_app/viewmodel/bottom_navigation_provider.dart';
import 'package:supporter_app/ui/home.dart';
import 'package:supporter_app/viewmodel/global_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(
              create: (BuildContext context) => AlarmDataProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => GlobalProvider()),
          ChangeNotifierProvider(
              create: (BuildContext context) => BottomNavigationProvider()),
        ],
        child: Home(),
      ),
    );
  }

  const MyApp({super.key});
}
