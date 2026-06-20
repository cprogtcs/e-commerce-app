import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ForgotPasswordText extends StatelessWidget {
  const ForgotPasswordText({super.key});

  @override
  Widget build(BuildContext context) => TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: () => context.pushNamed(Routs.Forgotpassword),
        child: Text(
          S.of(context).Forgot_Password,
          style: AppTextStyles.body.copyWith(color: AppColors.primary),
        ),
      );
}
