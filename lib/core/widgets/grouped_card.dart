import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// White rounded "inset grouped" container with soft iOS depth.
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
        color: isDark ? AppColors.darkSurface : AppColors.background,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: isDark
            ? null
            : const [
                BoxShadow(color: Color(0x0D000000), blurRadius: 8, offset: Offset(0, 2)),
              ],
      ),
      child: child,
    );
  }
}
