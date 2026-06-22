import 'package:flutter/material.dart';

import 'product_card_widget.dart';
import 'product_image_slot.dart';

class NewArrivalProductsGridViewWidget extends StatelessWidget {
  const NewArrivalProductsGridViewWidget({super.key, required this.products});

  final List<Map<String, String>> products;

  @override
  Widget build(BuildContext context) => GridView.builder(
        itemCount: products.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) => ProductCardWidget(
          name: products[index]["name"]!,
          image: products[index]["image"]!,
          routeName: products[index]["route"],
          imageGradient:
              index.isEven ? ProductImageSlot.peach : ProductImageSlot.blue,
        ),
      );
}
