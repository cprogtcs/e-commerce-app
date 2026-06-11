import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ResetPasswordButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const ResetPasswordButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: const Center(
          child: Text(
            "Reset password",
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
