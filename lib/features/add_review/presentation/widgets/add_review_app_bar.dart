import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class AddReviewAppBar extends StatelessWidget {
  const AddReviewAppBar({super.key});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.pop(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            S.of(context).add_review,
            style: AppTextStyles.navTitle,
          ),
        ],
      );
}
