import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/context_colors.dart';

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
      width: 55,
      height: 55,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : context.fieldSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: isSelected
            ? AppTextStyles.sectionTitle.copyWith(color: Colors.white)
            : AppTextStyles.sectionTitle,
      ),
    );
  }
}
