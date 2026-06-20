import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Centered rounded icon tile shown on the Forgot Password screen.
class ForgotPasswordIconTile extends StatelessWidget {
  const ForgotPasswordIconTile({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(
            Icons.lock_reset,
            color: AppColors.primary,
            size: 42,
          ),
        ),
      );
}
