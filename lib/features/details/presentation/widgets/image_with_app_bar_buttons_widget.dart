import 'package:ecommerce_app/features/details/presentation/widgets/button_app_bar_widget.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'details_peach_gradient.dart';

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
            borderRadius: BorderRadius.circular(22),
            gradient: DetailsPeachGradient.surface,
            boxShadow: const [
              BoxShadow(
                color: Color(0x33FF8233),
                blurRadius: 30,
                offset: Offset(0, 16),
                spreadRadius: -12,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/shirt.png',
            width: double.infinity,
            height: 350,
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
