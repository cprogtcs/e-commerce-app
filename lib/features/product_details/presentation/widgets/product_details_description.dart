import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// "Description" header + body copy for the product.
class ProductDetailsDescription extends StatelessWidget {
  const ProductDetailsDescription({super.key});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).description_label,
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 10),
          Text(
            S.of(context).classic_black_tee_description,
            style: AppTextStyles.bodyMuted,
          ),
        ],
      );
}
