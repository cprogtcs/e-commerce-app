import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class SignUpTextButton extends StatelessWidget {
  const SignUpTextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Center(
        child: Text(
          S.of(context).Sign_up,
          style: AppTextStyles.heading,
        ),
      );
}
