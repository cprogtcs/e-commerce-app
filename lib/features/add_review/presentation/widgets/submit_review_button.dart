import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SubmitReviewButton extends StatelessWidget {
  final VoidCallback onPressed;
  const SubmitReviewButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: const Center(
          child: Text(
            "Submit Review",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
