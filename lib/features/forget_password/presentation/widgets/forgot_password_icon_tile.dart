import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Centered rounded "icon tile" shown on the Forgot Password screen:
/// a soft translucent orange surface with a light border, warm glow shadow
/// and a centered orange [Icons.lock_reset] glyph.
class ForgotPasswordIconTile extends StatelessWidget {
  const ForgotPasswordIconTile({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryLight.withValues(alpha: 0.18),
                AppColors.primaryDark.withValues(alpha: 0.12),
              ],
            ),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: AppColors.primaryLight.withValues(alpha: 0.30),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.22),
                blurRadius: 24,
                offset: const Offset(0, 12),
                spreadRadius: -8,
              ),
            ],
          ),
          child: Icon(
            Icons.lock_reset,
            color: AppColors.primary,
            size: 44,
          ),
        ),
      );
}
