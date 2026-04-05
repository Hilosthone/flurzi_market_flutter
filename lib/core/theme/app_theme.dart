import 'package:flutter/material.dart';

class AppTheme {
  // 🏛️ The Professional Standard Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: const Color(0xFF283593), // Royal Blue
      scaffoldBackgroundColor: const Color(0xFFFFFFFF),

      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF283593),
        primary: const Color(0xFF283593),
        secondary: const Color(0xFF7B1FA2), // Purple Accent
        surface: const Color(0xFFF5F7FA),
        onSurface: const Color(0xFF121212),
        error: const Color(0xFFC62828),
      ),

      // 🏛️ Professional Typography
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF121212)),
        bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF616161)),
      ),

      // 🏛️ App Bar Branding
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF121212)),
        titleTextStyle: TextStyle(
          color: Color(0xFF283593),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      // 🏛️ Modern Button Style
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF283593),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: 0,
        ),
      ),
    );
  }
}