import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'review_stars_row.dart';

/// Reusable reviewer row: gradient avatar, name, star rating and review date.
///
/// Shared by every review entry in the reviews feature to avoid duplicating
/// the same widget tree per reviewer.
class ReviewListItem extends StatelessWidget {
  const ReviewListItem({
    super.key,
    required this.name,
    required this.imagePath,
    required this.date,
    this.avatarRadius = 24,
  });

  final String name;
  final String imagePath;
  final String date;
  final double avatarRadius;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: avatarRadius * 2,
            height: avatarRadius * 2,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primaryLight, AppColors.primaryDark],
              ),
            ),
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: avatarRadius,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: AppTextStyles.sectionHeader,
                      ),
                    ),
                    const ReviewStarsRow(rating: 5, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: AppTextStyles.bodyMuted,
                ),
              ],
            ),
          ),
        ],
      );
}
