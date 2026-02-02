import 'package:flutter/material.dart';

/// App color palette - dark theme focused
class AppColors {
  AppColors._();

  // Background colors
  static const Color background = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceLight = Color(0xFF2A2A2A);

  // Primary accent
  static const Color primary = Color(0xFF4ADE80);
  static const Color primaryDark = Color(0xFF22C55E);

  // Status colors for wear progress
  static const Color wearGood = Color(0xFF4ADE80); // Green - <70%
  static const Color wearWarning = Color(0xFFFBBF24); // Amber - 70-89%
  static const Color wearCritical = Color(0xFFEF4444); // Red - >=90%

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textTertiary = Color(0xFF71717A);

  // Border colors
  static const Color border = Color(0xFF27272A);
  static const Color borderLight = Color(0xFF3F3F46);

  // Semantic colors
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFFBBF24);
  static const Color info = Color(0xFF3B82F6);

  // Strava brand color
  static const Color strava = Color(0xFFFC4C02);

  /// Returns the appropriate wear color based on percentage
  static Color getWearColor(double percentage) {
    if (percentage >= 90) {
      return wearCritical;
    } else if (percentage >= 70) {
      return wearWarning;
    } else {
      return wearGood;
    }
  }

  /// Returns wear status text based on percentage
  static String getWearStatus(double percentage) {
    if (percentage >= 100) {
      return 'Overdue';
    } else if (percentage >= 90) {
      return 'Due now';
    } else if (percentage >= 70) {
      return 'Due soon';
    } else {
      return 'Good';
    }
  }
}
