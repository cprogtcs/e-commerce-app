import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../generated/l10n.dart';


class AddReviewAppBar extends StatelessWidget {
  const AddReviewAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: AppColors.gray,
            shape: const CircleBorder(),
          ),
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),

        Expanded(
          child: Center(
            child: Text(
              S.of(context).add_review,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),

        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: AppColors.gray,
            shape: const CircleBorder(),
          ),
          onPressed: () => context.pushByNamed('cart'),
          icon: const Icon(Icons.shopping_cart_outlined),
        ),
      ],
    );
  }
}