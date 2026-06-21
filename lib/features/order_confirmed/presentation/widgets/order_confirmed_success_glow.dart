import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Soft green radial glow layered over the screen backdrop, giving the success
/// screen its green tint. Wraps the centered success content.
class OrderConfirmedSuccessGlow extends StatelessWidget {
  final Widget child;

  const OrderConfirmedSuccessGlow({super.key, required this.child});

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.0, -0.4),
            radius: 1.0,
            colors: [
              AppColors.green.withValues(alpha: 0.20),
              AppColors.green.withValues(alpha: 0.0),
            ],
          ),
        ),
        child: child,
      );
}
