import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class HelloTextWidget extends StatelessWidget {
  const HelloTextWidget({super.key});

  @override
  Widget build(BuildContext context) =>
      Text(S.of(context).hello, style: AppTextStyles.subhead);
}
