import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class RememberMeText extends StatelessWidget {
  final bool isSwitched;
  final Function(bool)? onChanged;

  const RememberMeText({
    super.key,
    this.isSwitched = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(S.of(context).remember_me, style: AppTextStyles.body),
        Switch(value: isSwitched, onChanged: onChanged),
      ],
    );
  }
}
