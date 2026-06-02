import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class BackButtonAndTitleReview extends StatelessWidget {
  const BackButtonAndTitleReview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(AppColors.gray),
          ),
          onPressed: () {},
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        SizedBox(width: 150),
        Text(
          'Reviews',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}