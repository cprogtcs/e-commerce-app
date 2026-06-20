import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Reusable in-page section header: a [sectionTitle] on the left and a
/// "View All" action on the right (e.g. "Choose Brand", "New Arrival").
class HomeSectionHeaderWidget extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const HomeSectionHeaderWidget({
    super.key,
    required this.title,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.sectionHeader),
          TextButton(
            onPressed: onViewAll,
            child: Text(
              S.of(context).view_all,
              style: AppTextStyles.subhead.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
}
