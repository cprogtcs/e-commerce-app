import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ReviewsCountAndAddReviewButton extends StatelessWidget {
  const ReviewsCountAndAddReviewButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '245 ${S.of(context).reviews}',
            style: AppTextStyles.sectionHeader,
          ),
          TextButton(
            onPressed: () => context.pushNamed(Routs.addReview),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              foregroundColor: AppColors.primary,
            ),
            child: Text(
              S.of(context).add_review,
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
}
