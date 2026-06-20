import 'package:flutter/material.dart';

import 'app_colors.dart';

/// iOS-style typography for Laza.
///
/// Uses the platform system font (San Francisco on iOS, Roboto elsewhere) by
/// leaving [TextStyle.fontFamily] unset, with iOS sizes and weights.
///
/// Primary styles intentionally leave [TextStyle.color] unset so text inherits
/// the theme's label color (`onSurface`) and therefore adapts to light/dark
/// mode automatically. Muted styles use the iOS secondary gray, which is
/// legible on both light and dark surfaces.
class AppTextStyles {
  AppTextStyles._();

  // ── iOS-named scale (theme-colored) ──────────────────────────────────────

  /// Large bold screen title ("Welcome back", "Create account", "Profile").
  static const TextStyle largeTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
  );

  /// Centered hero title (forgot password, verification, order confirmed).
  static const TextStyle title2 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  /// Inline navigation-bar title ("My Cart", "Payment", "Reviews").
  static const TextStyle navTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  /// In-page section header ("Brands", "New Arrivals").
  static const TextStyle sectionHeader = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  /// Grouped-section caption ("CARD DETAILS") — uppercase, muted.
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
  );

  /// Subtitle / supporting text under a title.
  static const TextStyle subhead = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  /// Label on the primary (orange) button — always white on the orange fill.
  static const TextStyle button = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // ── Backward-compatible aliases (used across features) ───────────────────

  /// Big screen title. → [largeTitle]
  static TextStyle get heading => largeTitle;

  /// App-bar / page title. → [navTitle]
  static TextStyle get screenTitle => navTitle;

  /// In-page section header. → [sectionHeader]
  static TextStyle get sectionTitle => sectionHeader;

  /// Primary body text (inherits theme label color).
  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  /// Secondary / muted body text.
  static const TextStyle bodyMuted = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// Field labels / small captions. → [caption]
  static TextStyle get label => caption;

  /// Price emphasis (bold, inherits theme label color).
  static const TextStyle price = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );
}
