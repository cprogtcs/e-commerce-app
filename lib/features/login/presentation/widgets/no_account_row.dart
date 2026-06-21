import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../generated/l10n.dart';

class NoAccountRow extends StatelessWidget {
  const NoAccountRow({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).dont_have_account,
            style: AppTextStyles.bodyMuted,
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => context.pushByNamed(Routs.signup),
            child: Text(
              S.of(context).sign_up_now,
              style: AppTextStyles.bodyMuted.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
}
