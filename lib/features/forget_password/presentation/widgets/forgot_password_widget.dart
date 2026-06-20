import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ForgotPasswordWidget extends StatelessWidget {
  const ForgotPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
        S.of(context).Forgot_Password,
        textAlign: TextAlign.center,
        style: AppTextStyles.title2,
      );
}
