import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ReviewerNameAndRating extends StatelessWidget {
  const ReviewerNameAndRating({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Ronald Richards",
          style: AppTextStyles.sectionTitle,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: List.generate(
                5,
                (index) => const Icon(
                  Icons.star,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ),
            Text(
              "5.0",
              style: AppTextStyles.bodyMuted,
            ),
          ],
        ),
      ],
    );
  }
}
