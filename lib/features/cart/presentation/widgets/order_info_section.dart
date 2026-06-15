import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';

class OrderInfoSection extends StatelessWidget {
  const OrderInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).order_info,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        _row(S.of(context).subtotal, "\$110"),
        _row(S.of(context).shipping_cost, "\$10"),
        _row(S.of(context).total, "\$120"),
      ],
    );
  }

  Widget _row(String left, String right) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(left),
          const Spacer(),
          Text(right),
        ],
      ),
    );
  }
}