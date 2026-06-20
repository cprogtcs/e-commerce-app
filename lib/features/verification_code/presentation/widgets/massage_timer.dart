import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class MassageTimer extends StatelessWidget {
  const MassageTimer({
    super.key,
    required this.seconds,
    this.onResend,
  });

  final int seconds;
  final VoidCallback? onResend;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '00:${seconds.toString().padLeft(2, '0')}',
            style: AppTextStyles.body.copyWith(color: AppColors.primary),
          ),
          const SizedBox(width: 8),
          if (onResend != null)
            TextButton(
              onPressed: onResend,
              child: Text(
                S.of(context).resend_code,
                style: AppTextStyles.body.copyWith(color: AppColors.primary),
              ),
            )
          else
            Text(
              S.of(context).resend_confirmation_code,
              style: AppTextStyles.bodyMuted,
            ),
        ],
      );
}
