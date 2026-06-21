import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Left side of the home header: a small muted greeting above the bold
/// user name.
class HomeGreetingWidget extends StatelessWidget {
  const HomeGreetingWidget({super.key});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(S.of(context).good_morning, style: AppTextStyles.subhead),
          const SizedBox(height: 2),
          Text(
            S.of(context).welcome_to_laza,
            style: AppTextStyles.title2.copyWith(fontSize: 22),
          ),
        ],
      );
}
