import 'package:flutter/material.dart';
import 'payment_method_item.dart';

class PaymentMethodList extends StatelessWidget {
  final ValueNotifier<int> selectedIndexNotifier;

  const PaymentMethodList({
    super.key,
    required this.selectedIndexNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, child) {
        return Row(
          children: [
            PaymentMethodItem(
              imagePath: 'assets/master_card.png',
              isSelected: selectedIndex == 0,
              onTap: () => selectedIndexNotifier.value = 0,
            ),
            PaymentMethodItem(
              imagePath: 'assets/paypal.png',
              isSelected: selectedIndex == 1,
              onTap: () => selectedIndexNotifier.value = 1,
            ),
            PaymentMethodItem(
              imagePath: 'assets/bank.png',
              isSelected: selectedIndex == 2,
              onTap: () => selectedIndexNotifier.value = 2,
            ),
          ],
        );
      },
    );
  }
}
