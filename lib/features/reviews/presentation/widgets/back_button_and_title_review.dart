import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Reviews screen header: orange back chevron + bold "Reviews" title on the
/// leading side, and the orange "Write" action on the trailing side.
class BackButtonAndTitleReview extends StatelessWidget {
  const BackButtonAndTitleReview({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => context.pop(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            S.of(context).reviews,
            style: AppTextStyles.navTitle,
          ),
          const Spacer(),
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
