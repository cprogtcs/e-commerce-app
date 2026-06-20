import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Rounded image slot with a soft gray gradient and a centered muted glyph,
/// shown while/instead of an image. Pass [child] to overlay an actual image.
class ImagePlaceholderBox extends StatelessWidget {
  final double radius;
  final IconData icon;
  final Widget? child;

  const ImagePlaceholderBox({
    super.key,
    this.radius = 12,
    this.icon = Icons.image_outlined,
    this.child,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFEFEFF4), Color(0xFFE0E0E6)],
            ),
          ),
          child: child ??
              Icon(icon, color: AppColors.placeholder, size: 40),
        ),
      );
}
