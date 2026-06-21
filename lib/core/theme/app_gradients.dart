import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Reusable gradient & glass-surface tokens for Laza's iOS design language.
///
/// The HTML reference paints every screen with a soft orange radial glow over a
/// light linear base, floats translucent "glass" cards on top, and uses a warm
/// orange gradient (with a glow shadow) for the primary call-to-action. These
/// tokens centralize that look so widgets never re-create it by hand.
class AppGradients {
  AppGradients._();

  /// Warm orange call-to-action gradient (Sign In, Checkout, Save Card …).
  static const LinearGradient primaryButton = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF9A4D), Color(0xFFFF7A2E)],
  );

  /// Glow cast beneath the primary button / accent gradient surfaces.
  static List<BoxShadow> get primaryGlow => const [
        BoxShadow(
          color: Color(0x66FF7A2E),
          blurRadius: 30,
          offset: Offset(0, 14),
          spreadRadius: -10,
        ),
      ];

  /// Light grouped-app screen backdrop (home, cart, payment, profile …).
  static const Gradient appBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF8F9FC), Color(0xFFEFF1F6)],
  );

  /// Warm auth screen backdrop (login, sign up, reset password …).
  static const Gradient authBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFFFF6EF)],
  );

  /// Dark-mode screen backdrop.
  static const Gradient darkBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF000000), Color(0xFF1C1C1E)],
  );

  /// Soft orange radial glow layered above the screen backdrop.
  static const Gradient topGlow = RadialGradient(
    center: Alignment(0.0, -1.1),
    radius: 1.1,
    colors: [Color(0x29FF9A4D), Color(0x00FF9A4D)],
  );

  /// Translucent "glass" card fill (light mode).
  static const Color glassFill = Color(0xD9FFFFFF);

  /// Hairline border around glass surfaces.
  static const Color glassBorder = Color(0xB3FFFFFF);

  /// Soft drop shadow beneath floating glass cards.
  static List<BoxShadow> get glassShadow => const [
        BoxShadow(
          color: Color(0x1C111827),
          blurRadius: 24,
          offset: Offset(0, 10),
          spreadRadius: -14,
        ),
      ];

  /// Branded splash backdrop — warm radial orange.
  static const Gradient splash = RadialGradient(
    center: Alignment(0.0, -0.7),
    radius: 1.2,
    colors: [Color(0xFFFFC089), Color(0xFFFF8A3D), Color(0xFFF4661B)],
    stops: [0.0, 0.44, 0.86],
  );

  /// Dark graphite credit-card gradient.
  static const LinearGradient creditCard = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.cardDarkTop, AppColors.cardDarkBottom],
  );
}
