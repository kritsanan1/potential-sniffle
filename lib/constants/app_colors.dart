import 'package:flutter/material.dart';

class AppColors {
  // Primary Dark Theme Colors
  static const Color primaryDark = Color(0xFF0A0E27);
  static const Color secondaryDark = Color(0xFF1A1F3A);
  static const Color accentBlue = Color(0xFF3D5AFE);
  static const Color accentPurple = Color(0xFF7C4DFF);
  static const Color accentCyan = Color(0xFF00E5FF);
  
  // Social Platform Colors
  static const Color facebook = Color(0xFF1877F2);
  static const Color instagram = Color(0xFFE4405F);
  static const Color twitter = Color(0xFF1DA1F2);
  static const Color linkedin = Color(0xFF0A66C2);
  static const Color youtube = Color(0xFFFF0000);
  static const Color tiktok = Color(0xFF000000);
  static const Color pinterest = Color(0xFFE60023);
  
  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B8C1);
  static const Color textTertiary = Color(0xFF6B7280);
  
  // Background Colors
  static const Color backgroundDark = Color(0xFF0A0E27);
  static const Color cardDark = Color(0xFF1A1F3A);
  static const Color cardLight = Color(0xFF242B4A);
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Gradient Colors
  static const Gradient primaryGradient = LinearGradient(
    colors: [accentBlue, accentPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Gradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A1F3A), Color(0xFF242B4A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Chart Colors
  static const List<Color> chartColors = [
    accentBlue,
    accentPurple,
    accentCyan,
    success,
    warning,
    error,
    info,
  ];
}
