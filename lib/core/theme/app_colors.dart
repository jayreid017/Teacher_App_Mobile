import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // 💜 Brand Colors
  static const Color primary = Color(0xFF6B38E8);
  static const Color secondary = Color(0xFF8C52FF);

  // 🎨 Feature Colors
  static const Color student = Color(0xFF1AD1A5);
  static const Color schedule = Color(0xFFFF6B35);
  static const Color classes = Color(0xFF6B38E8);

  static const Gradient studentGradient = LinearGradient(
    colors: [Color(0xFF1AD1A5), Color(0xFF43E0C7)],
  );

  static const Gradient scheduleGradient = LinearGradient(
    colors: [Color(0xFFFF6B35), Color(0xFFFFA88D)],
  );

  static const Gradient classesGradient = LinearGradient(
    colors: [Color(0xFF6B38E8), Color(0xFF8E59FF)],
  );

  // 🧼 Backgrounds
  static const Color background = Color(0xFFF3EEFF);
  static const Color card = Color(0xFFFFFFFF);

  // ✍️ Text
  static const Color textPrimary = Color(0xFF2D2D3A);
  static const Color textSecondary = Color(0xFF6B7280);

  // Status
  static const Color success = Color(0xFF1AD1A5);
  static const Color warning = Color(0xFFFFB356);
  static const Color error = Color(0xFFFF6B35);
}
