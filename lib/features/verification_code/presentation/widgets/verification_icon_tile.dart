import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';

/// Centered rounded tile with a mail icon, shown above the verification title
/// (mirrors the forget-password hero glyph).
class VerificationIconTile extends StatelessWidget {
  const VerificationIconTile({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 92,
        height: 92,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppGradients.glassBorder),
          boxShadow: AppGradients.primaryGlow,
        ),
        child: const Icon(
          Icons.mark_email_read,
          color: AppColors.primary,
          size: 44,
        ),
      );
}
