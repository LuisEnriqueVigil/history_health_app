import 'package:flutter/material.dart';

/// App color constants matching the HTML prototype design
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2196F3); // Medical Blue
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color secondary = Color(0xFF00BCD4); // Teal

  // Status Colors
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color error = Color(0xFFF44336); // Red
  static const Color warning = Color(0xFFFFC107); // Amber

  // Background Colors
  static const Color background = Color(0xFFF5F5F5); // Light Gray
  static const Color surface = Color(0xFFFFFFFF); // White

  // Text Colors
  static const Color textPrimary = Color(0xFF212121); // Dark Gray
  static const Color textSecondary = Color(0xFF757575); // Medium Gray
  static const Color textHint = Color(0xFFBDBDBD); // Light Gray

  // Badge Colors
  static const Color badgeActiveBackground = Color(0xFFE8F5E9);
  static const Color badgeActiveText = Color(0xFF4CAF50);
  static const Color badgeCompletedBackground = Color(0xFFF5F5F5);
  static const Color badgeCompletedText = Color(0xFF757575);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  // Shadow Colors
  static const Color shadow = Color(0x1A000000); // 10% black
  static const Color shadowDark = Color(0x26000000); // 15% black
}
