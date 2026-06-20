import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class WelcomeTextAppBarWidget extends StatelessWidget {
  const WelcomeTextAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          S.of(context).Welcome,
          style: AppTextStyles.largeTitle,
        ),
      );
}
