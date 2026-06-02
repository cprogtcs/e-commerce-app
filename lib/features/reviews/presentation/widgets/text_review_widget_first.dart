import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class TextReviewWidget extends StatelessWidget {
  const TextReviewWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...",
      style: TextStyle(fontSize: 14, color: AppColors.grey),
    );
  }
}
