import 'package:flutter/material.dart';

class AppColors {
  // Primary
  static const Color primary = Color(0xFF4F7CFF);
  static const Color primaryLight = Color(0xFF8AA8FF);
  static const Color primaryDark = Color(0xFF2B5FC7);

  // Semantic Colors
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9500);
  static const Color error = Color(0xFFFF3B30);
  static const Color info = Color(0xFF5AC8FA);

  // Neutral Colors
  static const Color background = Color(0xFFF8F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF2F4F7);

  // Text Colors
  static const Color primaryText = Color(0xFF111827);
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color tertiaryText = Color(0xFF9CA3AF);
  static const Color inverseText = Color(0xFFFFFFFF);

  // Border & Divider
  static const Color divider = Color(0xFFE5E7EB);
  static const Color border = Color(0xFFD1D5DB);

  // Overlay
  static const Color overlay = Color(0x00000000);
  static const Color scrim = Color(0x80000000);

  // Helper methods
  static Color primaryWithOpacity(double opacity) {
    return primary.withValues(alpha: opacity);
  }

  static Color successWithOpacity(double opacity) {
    return success.withValues(alpha: opacity);
  }

  static Color errorWithOpacity(double opacity) {
    return error.withValues(alpha: opacity);
  }

  static Color warningWithOpacity(double opacity) {
    return warning.withValues(alpha: opacity);
  }
}
