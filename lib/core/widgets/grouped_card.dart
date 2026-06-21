import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

/// Translucent "glass" rounded "inset grouped" container with soft iOS depth.
///
/// The building block for grouped-style screens (address, payment, profile,
/// cart summary). Adapts its surface color to the active theme brightness.
class GroupedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const GroupedCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = 16,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppGradients.glassFill,
        borderRadius: BorderRadius.circular(radius),
        border: isDark
            ? null
            : Border.all(color: AppGradients.glassBorder, width: 1),
        boxShadow: isDark ? null : AppGradients.glassShadow,
      ),
      child: child,
    );
  }
}
