import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ReviewDateWidget extends StatelessWidget {
  const ReviewDateWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.access_time_filled,
          size: 16,
          color: AppColors.textSecondary,
        ),
        const SizedBox(width: 5),
        Text(
          "13 Sep, 2020",
          style: AppTextStyles.label,
        ),
      ],
    );
  }
}
