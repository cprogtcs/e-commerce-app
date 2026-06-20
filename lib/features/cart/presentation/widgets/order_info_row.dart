import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';

class OrderInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const OrderInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Text(
            label,
            style: isTotal ? AppTextStyles.sectionHeader : AppTextStyles.subhead,
          ),
          const Spacer(),
          Text(
            value,
            style: isTotal
                ? AppTextStyles.price.copyWith(fontSize: 18)
                : AppTextStyles.body,
          ),
        ],
      );
}
