import 'package:ecommerce_app/features/details/presentation/widgets/details_peach_gradient.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// The large product photo on a peach gradient card. When [image] changes
/// (thumbnail switch) the outgoing photo fades + zooms out while the incoming
/// one fades + zooms in, for a smooth "cross-zoom" gallery transition.
class ProductDetailsAnimatedImage extends StatelessWidget {
  final String image;

  const ProductDetailsAnimatedImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) => Container(
        height: 350,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: DetailsPeachGradient.surface,
        ),
        clipBehavior: Clip.antiAlias,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (currentChild, previousChildren) => Stack(
            fit: StackFit.expand,
            alignment: Alignment.center,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          ),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.92, end: 1).animate(animation),
              child: child,
            ),
          ),
          child: Image.asset(
            image,
            key: ValueKey<String>(image),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(
                Icons.checkroom_rounded,
                size: 96,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      );
}
