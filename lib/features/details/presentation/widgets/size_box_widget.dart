import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/app_text_styles.dart';

class SizeBoxWidget extends StatelessWidget {
  final String text;
  final bool isSelected;

  const SizeBoxWidget({
    super.key,
    required this.text,
    required String size,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? null : AppGradients.glassFill,
        gradient: isSelected ? AppGradients.primaryButton : null,
        borderRadius: BorderRadius.circular(13),
        border: isSelected
            ? null
            : Border.all(color: AppGradients.glassBorder, width: 1),
        boxShadow:
            isSelected ? AppGradients.primaryGlow : AppGradients.glassShadow,
      ),
      child: Text(
        text,
        style: AppTextStyles.sectionTitle.copyWith(
          fontSize: 14,
          color: isSelected ? Colors.white : AppColors.textPrimary,
        ),
      ),
    );
  }
}
