import 'package:flutter/material.dart';
import 'package:menudraw/src/about_screen.dart';
import 'package:menudraw/src/home_screen.dart';
import 'package:menudraw/src/navbar.dart';
import 'package:menudraw/src/notifications_screen.dart';
import 'package:menudraw/src/search_screen.dart';
import 'package:menudraw/src/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      routes: {
        '/home': (context) => HomeScreen(),
        '/search': (context) => SearchScreen(),
        '/notifications': (context) => NotificationsScreen(),
        '/settings': (context) => SettingsScreen(),
        '/about': (context) => AboutScreen(),
      },
      home: HomeScreen(), // Puedes usar home o initialRoute
    );
  }
}