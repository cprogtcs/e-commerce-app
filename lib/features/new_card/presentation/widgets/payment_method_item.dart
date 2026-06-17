import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_helper.dart';

class PaymentMethodItem extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentMethodItem({
    super.key,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: AppHelper.height(context) * 0.08,
          margin: EdgeInsets.symmetric(horizontal: AppHelper.width(context) * 0.01),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.orange.withOpacity(0.1) : AppColors.gray,
            borderRadius: BorderRadius.circular(10),
            border: isSelected ? Border.all(color: AppColors.orange) : null,
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              width: AppHelper.width(context) * 0.1,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
