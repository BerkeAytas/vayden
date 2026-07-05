import 'package:flutter/material.dart';

class AppShadows {
  static List<BoxShadow> get none => const [];

  // Subtle - for cards on light background
  static List<BoxShadow> get subtle => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  // Low - for elevated surfaces
  static List<BoxShadow> get low => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.06),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ];

  // Medium - for modals
  static List<BoxShadow> get medium => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  // High - for dialogs
  static List<BoxShadow> get high => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.12),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];

  // Helper methods
  static BoxShadow getShadow({
    double blurRadius = 8,
    double offsetY = 2,
    double opacity = 0.04,
  }) {
    return BoxShadow(
      color: Colors.black.withValues(alpha: opacity),
      blurRadius: blurRadius,
      offset: Offset(0, offsetY),
    );
  }
}
