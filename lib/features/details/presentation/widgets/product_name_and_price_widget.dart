import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class ProductNameAndPriceWidget extends StatelessWidget {
  const ProductNameAndPriceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Nike Club Fleece",
          style: AppTextStyles.sectionHeader.copyWith(fontSize: 19),
        ),
        Text(
          "\$ 120",
          style: AppTextStyles.sectionHeader.copyWith(fontSize: 19),
        ),
      ],
    );
  }
}
