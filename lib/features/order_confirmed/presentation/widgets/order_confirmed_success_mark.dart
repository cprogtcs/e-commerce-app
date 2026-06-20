import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Centered iOS success mark: an outer translucent green halo containing a
/// solid green circle with a white check glyph and a soft green shadow.
class OrderConfirmedSuccessMark extends StatelessWidget {
  const OrderConfirmedSuccessMark({super.key});

  @override
  Widget build(BuildContext context) => Container(
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.green.withValues(alpha: 0.12),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.green,
            boxShadow: [
              BoxShadow(
                color: AppColors.green.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 44,
          ),
        ),
      );
}
