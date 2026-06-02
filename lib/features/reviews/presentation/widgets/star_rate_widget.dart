import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class StarRateWidget extends StatelessWidget {
  const StarRateWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(
            5,
            (index) => const Icon(
              Icons.star,
              color: Colors.amber,
              size: 18,
            ),
          ),
        ),
        const Text(
          "5.0",
          style: TextStyle(fontSize: 14, color: AppColors.grey),
        ),
      ],
    );
  }
}
