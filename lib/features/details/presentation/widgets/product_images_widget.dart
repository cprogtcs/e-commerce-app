import 'package:flutter/material.dart';

import 'image_box_widget.dart';

class ProductImagesWidget extends StatelessWidget {
  const ProductImagesWidget({
    super.key,
  });

  static const List<String> _images = [
    'assets/frontside.png',
    'assets/backside.png',
    'assets/side.png',
    'assets/handside.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        _images.length,
        (index) => ImageBoxWidget(
          image: _images[index],
          isSelected: index == 0,
        ),
      ),
    );
  }
}
