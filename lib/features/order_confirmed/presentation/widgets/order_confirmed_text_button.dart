import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Borderless orange text button shown beneath the primary call-to-action on
/// the order-confirmed screen.
class OrderConfirmedTextButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OrderConfirmedTextButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(color: AppColors.primary),
        ),
      );
}
