import 'package:ecommerce_app/features/details/presentation/widgets/button_app_bar_widget.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ImageWithAppBarButtonsWidget extends StatelessWidget {
  const ImageWithAppBarButtonsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 350,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFEFEFF4), Color(0xFFE0E0E6)],
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/shirt.png',
            width: double.infinity,
            height: 350,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(
                Icons.image_outlined,
                size: 64,
                color: AppColors.placeholder,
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
}
