import 'package:flutter/material.dart';

import 'add_to_cart_button.dart';
import 'total_price_and_add_to_cart_button_widget.dart';

/// Pinned bottom bar on the product details screen:
/// total label + price on the left, full-width "Add to Cart" CTA on the right.
class DetailsBottomBarWidget extends StatelessWidget {
  const DetailsBottomBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        TotalPriceAndAddToCartButtonWidget(),
        SizedBox(width: 24),
        Expanded(child: AddToCartButton()),
      ],
    );
  }
}
