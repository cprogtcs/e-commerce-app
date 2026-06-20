import 'package:flutter/material.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';
import 'order_confirmed_success_mark.dart';

class OrderConfirmedView extends StatelessWidget {
  const OrderConfirmedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        const OrderConfirmedSuccessMark(),
        SizedBox(height: AppHelper.height(context) * 0.04),
        Text(
          S.of(context).order_confirmed_title,
          textAlign: TextAlign.center,
          style: AppTextStyles.title2,
        ),
        SizedBox(height: AppHelper.height(context) * 0.015),
        Text(
          S.of(context).order_confirmed_message,
          textAlign: TextAlign.center,
          style: AppTextStyles.subhead,
        ),
        const Spacer(),
        PrimaryButton(
          label: S.of(context).continue_shopping,
          onPressed: () => context.goByName(Routs.home),
        ),
        SizedBox(height: AppHelper.height(context) * 0.01),
        TextButton(
          onPressed: () => context.goByName(Routs.home),
          child: Text(
            S.of(context).go_to_orders,
            style: AppTextStyles.button.copyWith(color: AppColors.primary),
          ),
        ),
        SizedBox(height: AppHelper.height(context) * 0.02),
      ],
    );
  }
}
