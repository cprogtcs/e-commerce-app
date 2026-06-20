import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// A single bottom-navigation item: an icon tinted orange when [isActive],
/// muted gray otherwise. Used by [IconsDownAppBar].
class HomeNavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onPressed;

  const HomeNavItem({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 26,
          color: isActive ? AppColors.primary : AppColors.textSecondary,
        ),
      );
}
