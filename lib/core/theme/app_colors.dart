import 'package:flutter/material.dart';

/// iOS-flavored color system for the "Laza" design language:
/// a single orange tint, near-black labels, grouped neutral surfaces and the
/// standard iOS system greens/reds/blues.
///
/// All UI must reference these tokens — never hardcode hex values in widgets.
class AppColors {
  AppColors._();

  /// Brand tint — buttons, active states, prices, links, accents.
  static const Color primary = Color(0xFFFF8233);

  /// Lighter/darker tints used for the logo & accent gradients.
  static const Color primaryLight = Color(0xFFFFA463);
  static const Color primaryDark = Color(0xFFFF7A2E);

  /// iOS system blue (secondary accent / informational tiles).
  static const Color secondary = Color(0xFF007AFF);
  static const Color blue = Color(0xFF007AFF);
  static const Color blueDark = Color(0xFF007AFF);

  /// iOS system indigo (settings icon tiles).
  static const Color indigo = Color(0xFF5856D6);

  /// Plain screen / card surface.
  static const Color background = Color(0xFFFFFFFF);

  /// Grouped table background (settings-style screens).
  static const Color groupedBackground = Color(0xFFF2F2F7);

  /// Primary control fill (inputs, chips). Matches iOS systemGray6.
  static const Color gray = Color(0xFFF2F2F7);

  /// Secondary fill (rating tracks, inactive toggles). iOS systemGray5.
  static const Color fill = Color(0xFFE9E9EB);

  /// Placeholder glyph color inside image slots.
  static const Color placeholder = Color(0xFFC0C0C8);

  /// Hairline separator between grouped rows (systemSeparator).
  static const Color separator = Color(0x1A3C3C43);

  static const Color red = Color(0xFFFF3B30);

  /// Primary label.
  static const Color textPrimary = Color(0xFF1C1C1E);

  /// Secondary label.
  static const Color textSecondary = Color(0xFF8E8E93);

  /// "Normal" password-strength indicator.
  static const Color yellow = Color(0xFFFF9F0A);

  /// Success / verified / "strong" password indicator (iOS green).
  static const Color green = Color(0xFF34C759);

  static const Color grey = Color(0xFF8E8E93);

  /// Legacy accent kept aligned with the brand tint.
  static const Color orange = Color(0xFFFF8233);

  // Credit-card surface (dark graphite gradient).
  static const Color cardDarkTop = Color(0xFF3A3A3C);
  static const Color cardDarkBottom = Color(0xFF1C1C1E);

  // Dark theme surfaces
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF1C1C1E);
  static const Color darkField = Color(0xFF2C2C2E);
}
