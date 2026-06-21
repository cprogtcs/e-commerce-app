import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Bottom row of a product card: bold [price] on the left and an orange
/// star [rating] on the right.
class ProductPriceRatingRow extends StatelessWidget {
  final String price;
  final String rating;

  const ProductPriceRatingRow({
    super.key,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(price, style: AppTextStyles.price),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, size: 14, color: AppColors.primary),
              const SizedBox(width: 3),
              Text(
                rating,
                style: AppTextStyles.bodyMuted.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      );
}
