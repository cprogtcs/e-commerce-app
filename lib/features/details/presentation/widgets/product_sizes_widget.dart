import 'package:ecommerce_app/features/details/presentation/widgets/size_box_widget.dart';
import 'package:flutter/material.dart';

class ProductSizesWidget extends StatelessWidget {
  const ProductSizesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SizeBoxWidget(text: "S", size: "S"),
        SizedBox(width: 30),
        SizeBoxWidget(text: "M", size: "M"),
        SizedBox(width: 30),
        SizeBoxWidget(text: "L", size: "L"),
        SizedBox(width: 30),
        SizeBoxWidget(text: "XL", size: "XL"),
        SizedBox(width: 30),
        SizeBoxWidget(text: "2XL", size: "2XL"),
      ],
    );
  }
}
