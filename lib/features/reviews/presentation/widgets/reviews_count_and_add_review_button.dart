import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';

class ReviewsCountAndAddReviewButton extends StatelessWidget {
  const ReviewsCountAndAddReviewButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          '245 Reviews',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Container(
          height: 35,
          width: 114,
          decoration: BoxDecoration(
            color: AppColors.orange,
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextButton(
            onPressed: () {
              context.pushNamed(Routs.addReview);
            },
            child: const Center(
              child: Text(
                "Add Review",
                style: TextStyle(color: AppColors.gray),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
