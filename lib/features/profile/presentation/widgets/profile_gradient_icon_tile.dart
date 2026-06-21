import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// A small (29x29) rounded gradient tile holding a white icon.
///
/// Single reusable building block for every profile settings row and the
/// user-card avatar accent, so the gradient/icon treatment is never repeated.
class ProfileGradientIconTile extends StatelessWidget {
  final Gradient gradient;
  final IconData icon;
  final double size;
  final double radius;
  final double iconSize;

  const ProfileGradientIconTile({
    super.key,
    required this.gradient,
    required this.icon,
    this.size = 29,
    this.radius = 9,
    this.iconSize = 17,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Icon(icon, color: AppColors.background, size: iconSize),
      );
}
