import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/context_colors.dart';

/// A pill-shaped brand chip. The active chip uses the orange primary gradient
/// with white text and a soft glow; inactive chips are translucent white glass
/// with dark text.
class BrandWidget extends StatelessWidget {
  final String name;
  final String asset;
  final bool selected;

  const BrandWidget({
    super.key,
    required this.name,
    required this.asset,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 48,
        decoration: BoxDecoration(
          gradient: selected ? AppGradients.primaryButton : null,
          color: selected ? null : AppGradients.glassFill,
          borderRadius: BorderRadius.circular(999),
          border: selected
              ? null
              : Border.all(color: AppGradients.glassBorder, width: 1),
          boxShadow:
              selected ? AppGradients.primaryGlow : AppGradients.glassShadow,
        ),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: context.cardSurface,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(asset),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                name,
                style: AppTextStyles.body.copyWith(
                  color: selected ? Colors.white : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
}
