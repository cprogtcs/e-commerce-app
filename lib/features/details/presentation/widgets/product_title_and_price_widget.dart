import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class ProductTitleAndPriceWidget extends StatelessWidget {
  const ProductTitleAndPriceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Men's printed pullover hoodie",
          style: AppTextStyles.bodyMuted,
        ),
        Text(
          "\$ Price",
          style: AppTextStyles.price,
        ),
      ],
    );
  }
}
