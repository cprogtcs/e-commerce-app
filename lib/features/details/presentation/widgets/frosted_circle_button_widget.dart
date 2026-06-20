import 'dart:ui';

import 'package:flutter/material.dart';

/// Circular frosted-glass overlay button used over the product image header
/// (back button top-left, favorite top-right).
class FrostedCircleButtonWidget extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onPressed;

  const FrostedCircleButtonWidget({
    super.key,
    required this.icon,
    required this.iconColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) => ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Material(
            color: Colors.white.withValues(alpha: 0.55),
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onPressed,
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: 40,
                height: 40,
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ),
          ),
        ),
      );
}
