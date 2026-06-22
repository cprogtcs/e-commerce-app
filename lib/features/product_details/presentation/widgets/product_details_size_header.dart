import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// "Size" section header with a muted "Size guide" link on the right.
class ProductDetailsSizeHeader extends StatelessWidget {
  const ProductDetailsSizeHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(S.of(context).size, style: AppTextStyles.sectionTitle),
          Text(S.of(context).size_guide, style: AppTextStyles.bodyMuted),
        ],
      );
}
