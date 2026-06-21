import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

/// A small label + value pair printed on the dark credit card
/// (e.g. "CARD HOLDER" / "Jenny Wilson", "EXPIRES" / "04/27").
class PaymentCardField extends StatelessWidget {
  final String label;
  final String value;

  const PaymentCardField({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.caption.copyWith(color: Colors.white60),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.body.copyWith(color: Colors.white),
          ),
        ],
      );
}
