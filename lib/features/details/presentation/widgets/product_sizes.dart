import 'package:flutter/material.dart';

class ProductSizes extends StatelessWidget {
  const ProductSizes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Size",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "Size guide",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

