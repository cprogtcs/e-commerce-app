import 'package:flutter/material.dart';

import '../../../../generated/assets.dart';
import 'brand_widget.dart';

class BrandsListWidget extends StatelessWidget {
  const BrandsListWidget({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 64,
        child: ListView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            BrandWidget(
              name: "Adidas",
              asset: Assets.assetsAdidas,
              selected: true,
            ),
            const SizedBox(width: 12),
            BrandWidget(name: "Nike", asset: Assets.assetsNike),
            const SizedBox(width: 12),
            BrandWidget(name: "Fila", asset: Assets.assetsFila),
            const SizedBox(width: 12),
            BrandWidget(name: "Adidas", asset: Assets.assetsAdidas),
          ],
        ),
      );
}
