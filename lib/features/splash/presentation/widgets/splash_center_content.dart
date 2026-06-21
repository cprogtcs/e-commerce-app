import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import 'splash_logo_mark.dart';

class SplashCenterContent extends StatelessWidget {
  const SplashCenterContent({super.key});

  @override
  Widget build(BuildContext context) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SplashLogoMark(),
          SizedBox(height: AppHelper.height(context) * 0.03),
          Text(
            'LAZA',
            style: AppTextStyles.largeTitle.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            S.of(context).welcome_to_laza,
            style: AppTextStyles.subhead.copyWith(
              color: const Color(0xE6FFFFFF),
            ),
          ),
        ],
      );
}
