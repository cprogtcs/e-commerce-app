import 'package:flutter/material.dart';

import '../theme/app_gradients.dart';
import '../theme/app_text_styles.dart';

class SocialAuthButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const SocialAuthButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onPressed,
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: AppGradients.glassFill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppGradients.glassBorder, width: 1),
            boxShadow: AppGradients.glassShadow,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      );
}
