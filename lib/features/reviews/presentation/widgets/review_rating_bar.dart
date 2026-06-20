import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// A single rating-distribution row in the reviews summary card:
/// an orange progress fill over the inactive [AppColors.fill] track.
class ReviewRatingBar extends StatelessWidget {
  const ReviewRatingBar({
    super.key,
    required this.fraction,
  });

  /// Portion of the track filled, 0.0 to 1.0.
  final double fraction;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: fraction.clamp(0.0, 1.0),
          minHeight: 6,
          backgroundColor: AppColors.fill,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
        ),
      );
}
