import 'package:flutter/material.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../generated/l10n.dart';
import 'cart_summary_section.dart';

class DeliveryAddressSection extends StatelessWidget {
  const DeliveryAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CartSummarySection(
      caption: S.of(context).delivery_address,
      label: "Chhatak, Sunamgonj 12/8AB",
      tile: Container(
        height: 44,
        width: 44,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.fieldSurface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset('assets/location.png'),
      ),
    );
  }
}
