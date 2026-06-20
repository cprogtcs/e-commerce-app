import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ProductReviewsWidget extends StatelessWidget {
  const ProductReviewsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).reviews,
          style: AppTextStyles.sectionTitle,
        ),
        Text(
          S.of(context).view_all,
          style: AppTextStyles.bodyMuted,
        ),
      ],
    );
  }
}
