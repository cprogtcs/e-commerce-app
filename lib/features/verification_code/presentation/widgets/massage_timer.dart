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
  Widget build(BuildContext context) => onResend != null
      ? Center(
          child: TextButton(
            onPressed: onResend,
            child: Text(
              S.of(context).resend_code,
              style: AppTextStyles.body.copyWith(color: AppColors.primary),
            ),
          ),
        )
      : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              S.of(context).resend_confirmation_code,
              style: AppTextStyles.bodyMuted,
            ),
            const SizedBox(width: 6),
            Text(
              '00:${seconds.toString().padLeft(2, '0')}',
              style: AppTextStyles.body.copyWith(color: AppColors.primary),
            ),
          ],
        );
}
