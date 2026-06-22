import 'package:ecommerce_app/core/widgets/tappable_image_preview.dart';
import 'package:ecommerce_app/features/details/presentation/widgets/button_app_bar_widget.dart';
import 'package:flutter/material.dart';

import 'product_details_animated_image.dart';

/// Large product image header. Animates in (fade + rise) when the screen opens,
/// cross-zooms between gallery photos, and opens a fullscreen zoomable preview
/// on tap. The back / favorite buttons float on top.
class ProductDetailsImageHeader extends StatelessWidget {
  final String image;

  const ProductDetailsImageHeader({super.key, required this.image});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) => Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 28),
            child: child,
          ),
        ),
        child: Stack(
          children: [
            TappableImagePreview(
              assetPath: image,
              child: ProductDetailsAnimatedImage(image: image),
            ),
            const Positioned(
              top: 15,
              left: 15,
              right: 15,
              child: ButtonAppBarWidget(),
            ),
          ],
        ),
      );
}
