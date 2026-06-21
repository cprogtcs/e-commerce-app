import 'package:flutter/material.dart';

import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/context_colors.dart';
import 'add_to_cart_button.dart';
import 'total_price_and_add_to_cart_button_widget.dart';

/// Pinned bottom bar on the product details screen: a glass translucent
/// surface with a hairline top border holding the total label + price on the
/// left and a full-width "Add to Cart" CTA on the right.
class DetailsBottomBarWidget extends StatelessWidget {
  const DetailsBottomBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppGradients.glassFill,
        border: Border(top: BorderSide(color: context.hairline)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: const Row(
        children: [
          TotalPriceAndAddToCartButtonWidget(),
          SizedBox(width: 24),
          Expanded(child: AddToCartButton()),
        ],
      ),
    );
  }
}
