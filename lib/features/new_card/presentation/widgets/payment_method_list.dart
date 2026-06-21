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
              icon: Icons.credit_card,
              // Brand trademark — intentionally not localized.
              label: 'Visa',
              isSelected: selectedIndex == 0,
              onTap: () => selectedIndexNotifier.value = 0,
            ),
            PaymentMethodItem(
              icon: Icons.payments,
              label: 'Master',
              isSelected: selectedIndex == 1,
              onTap: () => selectedIndexNotifier.value = 1,
            ),
            PaymentMethodItem(
              icon: Icons.account_balance,
              label: 'PayPal',
              isSelected: selectedIndex == 2,
              onTap: () => selectedIndexNotifier.value = 2,
            ),
          ],
        );
      },
    );
  }
}
