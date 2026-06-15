import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class DeliveryAddressSection extends StatelessWidget {
  const DeliveryAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              S.of(context).delivery_address,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
        const SizedBox(height: 10),

        Row(
          children: [
            Container(
              height: 40,
              width: 40,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset('assets/location.png'),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text("Chhatak, Sunamgonj 12/8AB"),
            ),
            const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ],
    );
  }
}