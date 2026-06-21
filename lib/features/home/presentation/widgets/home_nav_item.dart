import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// A single bottom-navigation item: an icon above an optional 10px [label],
/// tinted orange when [isActive] and muted gray otherwise. Used by
/// [IconsDownAppBar].
class HomeNavItem extends StatelessWidget {
  final IconData icon;
  final String? label;
  final bool isActive;
  final VoidCallback onPressed;

  const HomeNavItem({
    super.key,
    required this.icon,
    required this.onPressed,
    this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color color =
        isActive ? AppColors.primary : AppColors.textSecondary;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 24, color: color),
            if (label != null) ...[
              const SizedBox(height: 4),
              Text(
                label!,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
