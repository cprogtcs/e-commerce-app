import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_caption.dart';

/// A grouped section header (caption + chevron) wrapping a single selectable
/// row: leading [tile] glyph/image, a [label], and an iOS verified check.
///
/// Shared by the delivery-address and payment-method blocks on the cart.
class CartSummarySection extends StatelessWidget {
  final String caption;
  final Widget tile;
  final String label;

  const CartSummarySection({
    super.key,
    required this.caption,
    required this.tile,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: SectionCaption(caption)),
            const Icon(Icons.chevron_right, color: AppColors.primary),
          ],
        ),
        GroupedCard(
          child: Row(
            children: [
              tile,
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: AppTextStyles.body)),
              const Icon(Icons.verified, color: AppColors.green),
            ],
          ),
        ),
      ],
    );
  }
}
