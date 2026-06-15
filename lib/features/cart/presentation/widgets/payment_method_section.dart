import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';

class PaymentMethodSection extends StatelessWidget {
  const PaymentMethodSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              S.of(context).payment_method,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            Image.asset('assets/visa.png', height: 30),
            const SizedBox(width: 10),
            const Expanded(child: Text("Visa Classic")),
            const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ],
    );
  }
}