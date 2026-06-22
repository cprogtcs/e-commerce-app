import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Product name + price row with a muted subtitle underneath.
class ProductDetailsNameAndPrice extends StatelessWidget {
  final int price;

  const ProductDetailsNameAndPrice({super.key, required this.price});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  S.of(context).classic_black_tee,
                  style: AppTextStyles.sectionHeader.copyWith(fontSize: 19),
                ),
              ),
              Text(
                '\$$price',
                style: AppTextStyles.sectionHeader.copyWith(fontSize: 19),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            S.of(context).classic_black_tee_subtitle,
            style: AppTextStyles.bodyMuted,
          ),
        ],
      );
}
