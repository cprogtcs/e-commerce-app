import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class TotalPriceAndAddToCartButtonWidget extends StatelessWidget {
  const TotalPriceAndAddToCartButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          S.of(context).total_price,
          style: AppTextStyles.bodyMuted,
        ),
        const SizedBox(height: 4),
        Text(
          "\$125",
          style: AppTextStyles.navTitle,
        ),
      ],
    );
  }
}
