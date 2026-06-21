import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Centered iOS success mark: an outer ~110 translucent green halo containing an
/// inner ~78 circle filled with a green gradient and a soft green glow, with a
/// white check glyph centered.
class OrderConfirmedSuccessMark extends StatelessWidget {
  const OrderConfirmedSuccessMark({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.green.withValues(alpha: 0.14),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 78,
          height: 78,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF5FE08A), AppColors.green],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.green.withValues(alpha: 0.45),
                blurRadius: 22,
                offset: const Offset(0, 8),
                spreadRadius: -2,
              ),
            ],
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 46,
          ),
        ),
      );
}
