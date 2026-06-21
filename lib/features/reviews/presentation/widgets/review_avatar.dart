import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Circular 38px reviewer avatar with a white person glyph over an alternating
/// gradient: even indices use the orange brand tint, odd indices the iOS blue.
/// Single source of truth for the avatar so it is never re-created per reviewer.
class ReviewAvatar extends StatelessWidget {
  const ReviewAvatar({
    super.key,
    required this.index,
    this.size = 38,
  });

  /// Position in the review list — decides the gradient color pair.
  final int index;
  final double size;

  static const LinearGradient _orange = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primaryLight, AppColors.primary],
  );

  static const LinearGradient _blue = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF9AC8FF), AppColors.blue],
  );

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: index.isEven ? _orange : _blue,
        ),
        child: Icon(
          Icons.person,
          color: Colors.white,
          size: size * 0.55,
        ),
      );
}
