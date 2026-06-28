import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screen/splash_screen.dart';

void main() {
  runApp(const BookVerseApp());
}

class BookVerseApp extends StatelessWidget {
  const BookVerseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BookVerse',

      // App Theme
      theme: AppTheme.lightTheme,

      // First Screen
      home: const SplashScreen(),
    );
  }
}
