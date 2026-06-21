import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Named gradients for the profile settings icon tiles.
///
/// Each tile gets its own warm-to-saturated gradient, anchored on the shared
/// [AppColors] tokens so the brand palette stays the single source of truth.
class ProfileTileGradients {
  ProfileTileGradients._();

  static const LinearGradient _base = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primaryLight, AppColors.primaryDark],
  );

  /// Orange — Account Information.
  static const LinearGradient account = _base;

  /// Green — Password & Security.
  static const LinearGradient password = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5FE08A), AppColors.green],
  );

  /// Blue — My Orders.
  static const LinearGradient orders = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4AA3FF), AppColors.blue],
  );

  /// Indigo — My Cards.
  static const LinearGradient cards = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7B79E0), AppColors.indigo],
  );

  /// Graphite — Dark Mode.
  static const LinearGradient darkMode = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.cardDarkTop, AppColors.cardDarkBottom],
  );

  /// Avatar accent — Profile user card.
  static const LinearGradient avatar = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primaryLight, AppColors.primary],
  );
}
