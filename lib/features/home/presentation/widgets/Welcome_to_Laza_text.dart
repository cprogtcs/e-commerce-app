import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class WelcomeToLazatText extends StatelessWidget {
  const WelcomeToLazatText({super.key});

  @override
  Widget build(BuildContext context) =>
      Text(S.of(context).welcome_to_laza, style: AppTextStyles.largeTitle);
}
