import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Theme-aware surface colors resolved from the active [Brightness].
///
/// Widgets should use these for backgrounds, cards, fields and hairlines so the
/// UI adapts when the user toggles dark mode. Foreground colors that must stay
/// fixed (white text on the orange button or the dark credit card, colored
/// icon tiles, the success check) should keep their literal color.
extension AppContextColors on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Plain screen background (white in light, black in dark).
  Color get screenSurface =>
      isDarkMode ? AppColors.darkBackground : AppColors.background;

  /// Grouped (settings-style) screen background.
  Color get groupedSurface =>
      isDarkMode ? AppColors.darkBackground : AppColors.groupedBackground;

  /// Elevated card / sheet surface that sits on a screen background.
  Color get cardSurface =>
      isDarkMode ? AppColors.darkSurface : AppColors.background;

  /// Input / chip fill.
  Color get fieldSurface =>
      isDarkMode ? AppColors.darkField : AppColors.gray;

  /// Hairline separator between grouped rows.
  Color get hairline =>
      isDarkMode ? const Color(0x33FFFFFF) : AppColors.separator;
}
