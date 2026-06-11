import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';

class ConfirmCode extends StatelessWidget {
  const ConfirmCode({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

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
            "Confirm Code",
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
