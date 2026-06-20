import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Centered rounded tile with a mail icon, shown above the verification title
/// (mirrors the forget-password hero glyph).
class VerificationIconTile extends StatelessWidget {
  const VerificationIconTile({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(28),
        ),
        child: const Icon(
          Icons.mark_email_read,
          color: AppColors.primary,
          size: 44,
        ),
      );
}
