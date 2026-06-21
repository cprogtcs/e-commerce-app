import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'details_peach_gradient.dart';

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
      width: 46,
      height: 46,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isSelected ? null : AppColors.gray,
        gradient: isSelected ? DetailsPeachGradient.surface : null,
        border: isSelected
            ? Border.all(color: AppColors.primary, width: 2)
            : null,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Image.asset(
        image,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.image_outlined,
          size: 18,
          color: AppColors.placeholder,
        ),
      ),
    );
  }
}
