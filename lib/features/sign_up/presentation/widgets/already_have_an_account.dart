import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(S.of(context).already_have_account, style: AppTextStyles.bodyMuted),
        TextButton(
          onPressed: () {
            context.pushNamed(Routs.login);
          },
          child: Text(
            S.of(context).login,
            style: AppTextStyles.body.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}

