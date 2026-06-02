import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class TotalPriceAndAddToCartButtonWidget extends StatelessWidget {
  const TotalPriceAndAddToCartButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Total Price",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Total_Price_Details
    
            SizedBox(height: 4),
    
            Text(
              "With VAT, SD",
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 14,
              ),
            ),
          ],
        ),
    
        const Text(
          "\$125",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}