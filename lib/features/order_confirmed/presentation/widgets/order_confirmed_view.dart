import 'package:flutter/material.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import 'order_confirmed_action_button.dart';

class OrderConfirmedView extends StatelessWidget {
  const OrderConfirmedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        Image.asset(
          'assets/phone.png',
          height: AppHelper.height(context) * 0.28,
          fit: BoxFit.contain,
        ),
        SizedBox(height: AppHelper.height(context) * 0.04),
        Text(
          S.of(context).order_confirmed_title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppHelper.height(context) * 0.015),
        Text(
          S.of(context).order_confirmed_message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const Spacer(),
        OrderConfirmedActionButton(
          label: S.of(context).go_to_orders,
          backgroundColor: AppColors.gray,
          foregroundColor: AppColors.textSecondary,
          onPressed: () => context.goByName(Routs.home),
        ),
        SizedBox(height: AppHelper.height(context) * 0.02),
        OrderConfirmedActionButton(
          label: S.of(context).continue_shopping,
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          onPressed: () => context.goByName(Routs.home),
        ),
        SizedBox(height: AppHelper.height(context) * 0.03),
      ],
    );
  }
}
