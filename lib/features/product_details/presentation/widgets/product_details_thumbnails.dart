import 'package:ecommerce_app/features/details/presentation/widgets/image_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/product_details_bloc.dart';

/// Row of gallery thumbnails. Tapping one makes it the header image.
class ProductDetailsThumbnails extends StatelessWidget {
  final List<String> images;
  final int selectedIndex;

  const ProductDetailsThumbnails({
    super.key,
    required this.images,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          images.length,
          (index) => GestureDetector(
            onTap: () => context
                .read<ProductDetailsBloc>()
                .add(SelectProductImageEvent(index)),
            child: AnimatedScale(
              scale: index == selectedIndex ? 1.0 : 0.86,
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              child: AnimatedOpacity(
                opacity: index == selectedIndex ? 1.0 : 0.45,
                duration: const Duration(milliseconds: 280),
                child: ImageBoxWidget(
                  image: images[index],
                  isSelected: index == selectedIndex,
                ),
              ),
            ),
          ),
        ),
      );
}
