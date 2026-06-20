import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import 'verification_icon_tile.dart';

class VerificationCode extends StatelessWidget {
  const VerificationCode({super.key});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          const VerificationIconTile(),
          const SizedBox(height: 28),
          Text(
            S.of(context).verification_code,
            style: AppTextStyles.title2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            S.of(context).resend_confirmation_code,
            style: AppTextStyles.subhead,
            textAlign: TextAlign.center,
          ),
        ],
      );
}
