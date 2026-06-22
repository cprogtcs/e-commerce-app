import 'package:ecommerce_app/core/widgets/tappable_image_preview.dart';
import 'package:ecommerce_app/features/details/presentation/widgets/button_app_bar_widget.dart';
import 'package:ecommerce_app/features/details/presentation/widgets/details_peach_gradient.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Large product image header. Tapping the image opens a fullscreen, zoomable
/// preview; the back / favorite buttons float on top.
class ProductDetailsImageHeader extends StatelessWidget {
  final String image;

  const ProductDetailsImageHeader({super.key, required this.image});

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          TappableImagePreview(
            assetPath: image,
            child: Container(
              height: 350,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: DetailsPeachGradient.surface,
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(
                    Icons.checkroom_rounded,
                    size: 96,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: 15,
            left: 15,
            right: 15,
            child: ButtonAppBarWidget(),
          ),
        ],
      );
}
