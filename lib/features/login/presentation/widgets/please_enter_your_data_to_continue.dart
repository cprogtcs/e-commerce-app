import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class PleaseEnterYourDataToContinue extends StatelessWidget {
  const PleaseEnterYourDataToContinue({super.key});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          S.of(context).please_enter_data,
          style: AppTextStyles.subhead,
        ),
      );
}
