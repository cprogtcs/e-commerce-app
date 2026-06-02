import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProductTitleAndPriceWidget extends StatelessWidget {
  const ProductTitleAndPriceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Men's printed pullover hoodie",
          style: TextStyle(color: AppColors.grey, fontSize: 14),
        ),
        Text(
          "\$ Price",
          style: TextStyle(
            color: AppColors.grey,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
