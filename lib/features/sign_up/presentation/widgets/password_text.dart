import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class PasswordText extends StatelessWidget {
  const PasswordText({
    super.key,
    required this.passwordStrength,
    required this.passwordColor,
  });

  final String passwordStrength;
  final Color passwordColor;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(S.of(context).password, style: AppTextStyles.sectionTitle),
          Text(
            passwordStrength,
            style: AppTextStyles.sectionTitle.copyWith(color: passwordColor),
          ),
        ],
      );
}
