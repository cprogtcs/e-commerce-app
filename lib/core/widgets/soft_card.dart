import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

/// A translucent "glass" rounded (default 18) surface with Laza's soft iOS
/// shadow and a subtle light border.
///
/// Unlike [GroupedCard] this does not force full width, so it suits inline
/// pieces such as horizontal chips and grid cards.
class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(10),
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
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
