import 'package:flutter/material.dart';

import '../../../../generated/assets.dart';
import 'brand_widget.dart';

class BrandsListWidget extends StatelessWidget {
  const BrandsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          BrandWidget(name: "Adidas", asset: Assets.assetsAdidas),

          const SizedBox(width: 10),

          BrandWidget(name: "Nike", asset: Assets.assetsNike),

          const SizedBox(width: 10),

          BrandWidget(name: "Fila", asset: Assets.assetsFila),

          const SizedBox(width: 10),

          BrandWidget(name: "Adidas", asset: Assets.assetsAdidas),
        ],
      ),
    );
  }
}
