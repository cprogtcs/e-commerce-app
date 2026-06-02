import 'package:ecommerce_app/features/details/presentation/widgets/button_app_bar_widget.dart';
import 'package:flutter/material.dart';

class ImageWithAppBarButtonsWidget extends StatelessWidget {
  const ImageWithAppBarButtonsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/shirt.png',
            width: double.infinity,
            height: 350,
            fit: BoxFit.cover,
          ),
        ),
    
        Positioned(
          top: 15,
          left: 15,
          right: 15,
          child: ButtonAppBarWidget(),
        ),
      ],
    );
  }
}