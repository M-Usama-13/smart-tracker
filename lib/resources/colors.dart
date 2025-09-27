import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF4B6FFF);
  static const Color accent = Color(0xFFFFC107);

  static const Color red = Color(0xFFE53935);
  static const Color green = Color(0xFF4CAF50);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Yellow for highlights/rewards
  static const Color error = Color(0xFFE53935); // Red for errors
  static const Color success = Color(0xFF4CAF50); // Green for success
  static const Color warning = Color(0xFFFF9800); // Orange for warnings
  static const Color info = Color(0xFF2196F3); // Info blue

  static const Color lightBackground = Color(0xFFF9FAFF); // Soft bluish-white
  static const Color lightCard = Colors.white;
  static const Color lightAppBar = Color(0xFFF9FAFF);

  static const Color lightTextPrimary = Color(0xFF1C1C1C); // Dark gray-black
  static const Color lightTextSecondary = Color(0xFF6F6F6F); // Medium gray
  static const Color lightTextDisabled = Color(0xFF9E9E9E); // Gray disabled

  static const Color lightIcon = Color(0xFF4B6FFF); // Blue icons
  static const Color lightIconInactive = Color(0xFF9E9E9E);

  static const Color lightBorder = Color(0xFFE0E0E0);
  static const Color lightDivider = Color(0xFFEEEEEE);

  static const Color lightShadow = Color(
    0x1A000000,
  ); // light shadow (10% black)

  static const Color darkBackground = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);
  static const Color darkAppBar = Color(0xFF1C1C1C);

  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFFB3B3B3);
  static const Color darkTextDisabled = Color(0xFF757575);

  static const Color darkIcon = Color(0xFF90CAF9); // Soft blue icons
  static const Color darkIconInactive = Color(0xFF616161);

  static const Color darkBorder = Color(0xFF2C2C2C);
  static const Color darkDivider = Color(0xFF333333);

  static const Color darkShadow = Color(0x66000000); // darker shadow

  static const Gradient backgroundGradientLight = LinearGradient(
    colors: [Color(0xFF4B6FFF), Color(0xFF6F8BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient backgroundGradientDark = LinearGradient(
    colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
