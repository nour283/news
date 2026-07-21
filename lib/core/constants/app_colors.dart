import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary blue – used for buttons, logo text, accents
  static const Color primary = Color(0xFF2D5BD0);

  // Light blue-grey – used as splash / background tint
  static const Color background = Color(0xFFE9EEFA);

  // Pure white – used for bottom card on onboarding
  static const Color white = Color(0xFFFFFFFF);

  // Dark / near-black text
  static const Color textDark = Color(0xFF0D0D0D);

  // Grey subtitle text
  static const Color textGrey = Color(0xFF6B7280);

  // Onboarding gradient — dark (bottom) → light (top)
  static const Color gradientDark = Color(0xFF2D5BD0);
  static const Color gradientLight = Color(0xFF7EB3FF);

  // Bottom navbar background (Figma: #FCE9EE at 80% opacity)
  static const Color navBarBg = Color(0xCCFCE9EE);

  // Transparent helper
  static const Color transparent = Colors.transparent;
}
