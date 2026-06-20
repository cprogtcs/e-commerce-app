import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';

class ImageBoxWidget extends StatelessWidget {
  final String image;
  final bool isSelected;

  const ImageBoxWidget({
    super.key,
    required this.image,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary.withValues(alpha: 0.08)
            : context.fieldSurface,
        border: Border.all(
          color: isSelected ? AppColors.primary : context.fieldSurface,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Image.asset(
        image,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.image_outlined,
          color: AppColors.placeholder,
        ),
      ),
    );
  }
}
