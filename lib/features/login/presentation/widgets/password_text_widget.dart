import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class PasswordTextWidgetColorAndStrength extends StatelessWidget {
  final String passwordStrength;
  final Color passwordColor;

  const PasswordTextWidgetColorAndStrength({
    super.key,
    required this.passwordStrength,
    required this.passwordColor,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(S.of(context).password, style: AppTextStyles.caption),
          Text(
            passwordStrength,
            style: AppTextStyles.caption.copyWith(color: passwordColor),
          ),
        ],
      );
}
