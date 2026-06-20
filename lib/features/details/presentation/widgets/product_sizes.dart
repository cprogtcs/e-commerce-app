import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ProductSizes extends StatelessWidget {
  const ProductSizes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).size,
          style: AppTextStyles.sectionTitle,
        ),
        Text(
          "Size guide",
          style: AppTextStyles.bodyMuted,
        ),
      ],
    );
  }
}
