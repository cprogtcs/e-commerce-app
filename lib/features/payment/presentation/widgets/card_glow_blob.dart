import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Soft orange radial glow blob painted in a corner of the dark credit card.
class CardGlowBlob extends StatelessWidget {
  final double size;

  const CardGlowBlob({super.key, this.size = 140});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.primary.withValues(alpha: 0.55),
              AppColors.primary.withValues(alpha: 0.0),
            ],
          ),
        ),
      );
}
