import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Rounded (13) product image area with a soft colored gradient background
/// (peach or blue) and a centered fallback icon. Pass [image] to overlay the
/// real asset.
class ProductImageSlot extends StatelessWidget {
  final String image;
  final Gradient gradient;

  /// Peach gradient (`#FFE9D8 → #FFD3B3`).
  static const Gradient peach = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFE9D8), Color(0xFFFFD3B3)],
  );

  /// Blue gradient (`#E4ECFA → #CBD9F2`).
  static const Gradient blue = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE4ECFA), Color(0xFFCBD9F2)],
  );

  const ProductImageSlot({
    super.key,
    required this.image,
    this.gradient = peach,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(gradient: gradient),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.image_outlined,
              color: AppColors.placeholder,
              size: 40,
            ),
          ),
        ),
      );
}
