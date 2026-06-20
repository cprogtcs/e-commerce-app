import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// A horizontal row of five rating stars used across the reviews feature
/// (summary card and each review entry). Filled stars use the brand tint,
/// empty stars use the inactive fill track.
class ReviewStarsRow extends StatelessWidget {
  const ReviewStarsRow({
    super.key,
    this.rating = 5,
    this.size = 16,
  });

  /// Number of filled stars out of five.
  final int rating;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          5,
          (index) => Padding(
            padding: const EdgeInsets.only(right: 2),
            child: Icon(
              index < rating ? Icons.star : Icons.star_border,
              color: index < rating ? AppColors.primary : AppColors.fill,
              size: size,
            ),
          ),
        ),
      );
}
