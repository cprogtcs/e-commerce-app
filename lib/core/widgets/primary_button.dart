import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// The standard full-width orange call-to-action used across the app
/// (Sign In, Sign Up, Checkout, Save Card, …).
///
/// Relies on the themed [ElevatedButton] (orange fill, 16px radius) so the
/// look stays consistent without repeating button styling per feature.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
                )
              : Text(label, style: AppTextStyles.button),
        ),
      );
}
