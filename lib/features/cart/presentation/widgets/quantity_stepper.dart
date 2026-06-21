import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/context_colors.dart';

/// A compact quantity control: a muted "remove" square, the current [quantity],
/// and a gradient-filled "add" square (white glyph).
///
/// Reused by every cart item row so the stepper stays consistent (DRY).
class QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  const QuantityStepper({
    super.key,
    required this.quantity,
    this.onIncrement,
    this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepperSquare(
          icon: Icons.remove,
          iconColor: AppColors.textPrimary,
          fill: context.fieldSurface,
          onTap: onDecrement,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('$quantity', style: AppTextStyles.price),
        ),
        const _StepperSquare(
          icon: Icons.add,
          iconColor: Colors.white,
          gradient: AppGradients.primaryButton,
        ),
      ],
    );
  }
}

/// Internal value-only square button used by [QuantityStepper].
class _StepperSquare extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color? fill;
  final Gradient? gradient;
  final VoidCallback? onTap;

  const _StepperSquare({
    required this.icon,
    required this.iconColor,
    this.fill,
    this.gradient,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 28,
        width: 28,
        decoration: BoxDecoration(
          color: fill,
          gradient: gradient,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: iconColor),
      ),
    );
  }
}
