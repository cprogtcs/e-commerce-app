import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_helper.dart';
import 'payment_card.dart';

class CardList extends StatelessWidget {
  const CardList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppHelper.height(context) * 0.22,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          PaymentCard(
            owner: 'abd',
            number: '0985991415',
            amount: '\$400',
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
          PaymentCard(
            owner: 'Abd',
            number: '0985991415',
            amount: '\$500',
            colors: [AppColors.blue, AppColors.blueDark],
          ),
        ],
      ),
    );
  }
}
