import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// A white, rounded (default 16) surface with the standard soft iOS shadow.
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
    this.radius = 16,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: child,
      );
}
