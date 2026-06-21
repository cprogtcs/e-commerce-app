import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/widgets/soft_card.dart';

/// Outline shopping-bag button with a small orange count badge at its
/// top-right corner. Opens the cart.
class CartBagButtonWidget extends StatelessWidget {
  final int count;

  const CartBagButtonWidget({super.key, this.count = 2});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => context.pushByNamed(Routs.cart),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const SoftCard(
              padding: EdgeInsets.all(10),
              radius: 14,
              child: Icon(
                Icons.shopping_bag_outlined,
                color: AppColors.textPrimary,
                size: 24,
              ),
            ),
            Positioned(
              right: -4,
              top: -4,
              child: Container(
                height: 18,
                width: 18,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.cardSurface, width: 1.5),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}
