import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProductReviewsWidget extends StatelessWidget {
  const ProductReviewsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Reviews",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text("View all", style: TextStyle(color: AppColors.grey)),
      ],
    );
  }
}
