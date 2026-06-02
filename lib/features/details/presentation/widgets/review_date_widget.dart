import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ReviewDateWidget extends StatelessWidget {
  const ReviewDateWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const 
    // ReviewDateWidget
    Row(
      children: [
        Icon(
          Icons.access_time_filled,
          size: 16,
          color: AppColors.grey,
        ),
        SizedBox(width: 5),
        Text(
          "13 Sep, 2020",
          style: TextStyle(color: AppColors.grey),
        ),
      ],
    );
  }
}
