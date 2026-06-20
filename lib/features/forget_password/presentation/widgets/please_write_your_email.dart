import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class PleaseWriteYourEmail extends StatelessWidget {
  const PleaseWriteYourEmail({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
        S.of(context).please_write_your_email,
        textAlign: TextAlign.center,
        style: AppTextStyles.subhead,
      );
}
