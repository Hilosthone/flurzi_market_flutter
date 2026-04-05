import 'package:flutter/material.dart';

class AppColors {
  // 🏛️ Primary Brand Colors (Deep & Trustworthy)
  static const Color primary = Color(0xFF283593);   // Royal Blue (Jumia/Fintech feel)
  static const Color primaryDark = Color(0xFF1A237E); // Deep Indigo

  // 🏛️ Secondary / Accent (Innovation & Flurzi Identity)
  static const Color accent = Color(0xFF7B1FA2);    // Purple Accent
  static const Color secondary = Color(0xFF8E24AA); // Lighter Purple

  // 🏛️ Neutral Base (Clean & Premium)
  static const Color background = Color(0xFFFFFFFF); // Pure White
  static const Color surface = Color(0xFFF5F7FA);    // Soft Grey Surface
  static const Color card = Color(0xFFFFFFFF);      // White Cards
  static const Color divider = Color(0xFFE0E0E0);   // Subtle Separators

  // 🏛️ Text Colors (High Contrast)
  static const Color textPrimary = Color(0xFF121212);   // Near Black
  static const Color textSecondary = Color(0xFF616161); // Medium Grey
  static const Color textDisabled = Color(0xFF9E9E9E);  // Light Grey

  // 🏛️ System & State Colors
  static const Color success = Color(0xFF2E7D32); // Trust-driven Green
  static const Color warning = Color(0xFFF9A825); // Warning Yellow
  static const Color error = Color(0xFFC62828);   // Error Red

  // 🏛️ Critical Economy Indicators (FLC System)
  // Used for balance labels and urgency-driven overlays
  static const Color flcLow = Color(0xFFFF9800);      // Orange (Warning)
  static const Color flcCritical = Color(0xFFD32F2F); // Red (Urgent)
  static const Color flcLocked = Color(0xFF7F0000);   // Dark Red (Locked State)

  // 🏛️ Layout Helper Colors
  static const Color border = Color(0xFFECEFF1);
  static const Color inputFill = Color(0xFFF8F9FB);
}