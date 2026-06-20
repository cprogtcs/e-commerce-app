import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class TextReviewWidget extends StatelessWidget {
  const TextReviewWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...",
        style: AppTextStyles.bodyMuted.copyWith(height: 1.4),
      );
}
