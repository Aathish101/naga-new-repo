import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const SmartBlindStickApp());
}

class SmartBlindStickApp extends StatelessWidget {
  const SmartBlindStickApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Blind Stick',
      theme: ThemeData(
        // The gorgeous Coral Red from your image
        primaryColor: const Color(0xFFFC6053), 
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFC6053),
          primary: const Color(0xFFFC6053),
          secondary: const Color(0xFF333333), // Dark grey for text
        ),
        scaffoldBackgroundColor: const Color(0xFFF9F9F9), // Very light grey background
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}