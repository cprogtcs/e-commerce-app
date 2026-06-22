import 'package:ecommerce_app/features/details/presentation/widgets/add_to_cart_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/context_colors.dart';
import 'product_details_total_price.dart';

/// Pinned bottom bar: total price on the left and the full-width
/// "Add to Cart" CTA (navigates to the reviews screen) on the right.
class ProductDetailsBottomBar extends StatelessWidget {
  const ProductDetailsBottomBar({super.key});

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: AppGradients.glassFill,
          border: Border(top: BorderSide(color: context.hairline)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: const Row(
          children: [
            ProductDetailsTotalPrice(),
            SizedBox(width: 24),
            Expanded(child: AddToCartButton()),
          ],
        ),
      );
}
