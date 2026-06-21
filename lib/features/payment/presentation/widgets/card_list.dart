import 'package:flutter/material.dart';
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
            owner: 'Jenny Wilson',
            number: '0985991415',
            expires: '04/27',
          ),
          PaymentCard(
            owner: 'Jenny Wilson',
            number: '0985991415',
            expires: '04/27',
          ),
        ],
      ),
    );
  }
}
