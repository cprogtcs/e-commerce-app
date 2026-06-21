import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/widgets/section_caption.dart';

class ReviewTextFieldWidget extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final int maxLines;
  final IconData? prefixIcon;

  const ReviewTextFieldWidget({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.maxLines = 1,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isMultiline = maxLines > 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionCaption(label),
        Container(
          constraints: isMultiline
              ? const BoxConstraints(minHeight: 96)
              : const BoxConstraints(),
          alignment: isMultiline ? Alignment.topLeft : Alignment.center,
          decoration: BoxDecoration(
            color: AppGradients.glassFill,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppGradients.glassBorder),
            boxShadow: AppGradients.glassShadow,
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: false,
              hintText: hintText,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              prefixIcon: prefixIcon == null
                  ? null
                  : Icon(prefixIcon, color: AppColors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }
}
