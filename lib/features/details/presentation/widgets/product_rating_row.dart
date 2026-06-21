import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Rating row shown beneath the product title: a run of orange stars followed
/// by a muted "5.0 · 45 reviews" caption.
class ProductRatingRow extends StatelessWidget {
  const ProductRatingRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          5,
          (index) => const Padding(
            padding: EdgeInsets.only(right: 2),
            child: Icon(Icons.star, color: AppColors.primary, size: 16),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          "5.0 · 45 ${S.of(context).reviews}",
          style: AppTextStyles.bodyMuted,
        ),
      ],
    );
  }
}
