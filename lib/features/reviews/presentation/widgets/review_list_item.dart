import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import 'review_avatar.dart';
import 'review_stars_row.dart';

/// Reviewer header row: gradient avatar, name + date, and the star rating.
///
/// Shared by every review entry so the tree is defined once and driven by data
/// instead of duplicating a near-identical widget per reviewer.
class ReviewListItem extends StatelessWidget {
  const ReviewListItem({
    super.key,
    required this.name,
    required this.date,
    required this.index,
    this.rating = 5,
  });

  final String name;
  final String date;
  final int rating;

  /// Position in the list — controls the alternating avatar gradient.
  final int index;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ReviewAvatar(index: index),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(date, style: AppTextStyles.bodyMuted),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ReviewStarsRow(rating: rating, size: 14),
        ],
      );
}
