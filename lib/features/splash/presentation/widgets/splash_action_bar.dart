import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class SplashActionBar extends StatelessWidget {
  const SplashActionBar({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(
          AppHelper.width(context) * 0.06,
          AppHelper.height(context) * 0.035,
          AppHelper.width(context) * 0.06,
          AppHelper.height(context) * 0.05,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryButton(
              label: S.of(context).Sign_up,
              onPressed: () => context.goByName(Routs.signup),
            ),
            SizedBox(height: AppHelper.height(context) * 0.016),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton(
                onPressed: () => context.goByName(Routs.login),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  S.of(context).login,
                  style: AppTextStyles.button.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}
