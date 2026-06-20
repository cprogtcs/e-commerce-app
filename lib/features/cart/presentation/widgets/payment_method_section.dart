import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'cart_summary_section.dart';

class PaymentMethodSection extends StatelessWidget {
  const PaymentMethodSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CartSummarySection(
      caption: S.of(context).payment_method,
      label: "Visa Classic",
      tile: Image.asset('assets/visa.png', height: 30),
    );
  }
}
