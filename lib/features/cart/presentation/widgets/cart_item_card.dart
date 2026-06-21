import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import 'cart_item_thumbnail.dart';
import 'quantity_stepper.dart';

class CartItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final int quantity;
  final IconData icon;
  final List<Color> gradientColors;

  const CartItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
    required this.gradientColors,
    this.quantity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return GroupedCard(
      radius: 18,
      child: Row(
        children: [
          CartItemThumbnail(icon: icon, gradientColors: gradientColors),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTextStyles.bodyMuted),
                const SizedBox(height: 6),
                Text(price, style: AppTextStyles.price),
              ],
            ),
          ),
          const SizedBox(width: 8),
          QuantityStepper(quantity: quantity),
        ],
      ),
    );
  }
}
