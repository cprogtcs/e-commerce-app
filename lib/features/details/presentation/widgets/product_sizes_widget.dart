import 'package:ecommerce_app/features/details/presentation/widgets/size_box_widget.dart';
import 'package:flutter/material.dart';

class ProductSizesWidget extends StatelessWidget {
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  const ProductSizesWidget({
    super.key,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  static const List<String> sizes = ['S', 'M', 'L', 'XL', '2XL'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: sizes
          .map(
            (size) => GestureDetector(
              onTap: () => onSizeSelected(size),
              child: SizeBoxWidget(
                text: size,
                size: size,
                isSelected: size == selectedSize,
              ),
            ),
          )
          .toList(),
    );
  }
}
