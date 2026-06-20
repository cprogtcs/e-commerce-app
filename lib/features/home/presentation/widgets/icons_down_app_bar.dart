import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/util/app_extensions.dart';
import 'home_nav_item.dart';

class IconsDownAppBar extends StatelessWidget {
  const IconsDownAppBar({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          HomeNavItem(icon: Icons.home, isActive: true, onPressed: () {}),
          HomeNavItem(icon: Icons.favorite_border, onPressed: () {}),
          HomeNavItem(
            icon: Icons.shopping_bag_outlined,
            onPressed: () => context.pushByNamed(Routs.cart),
          ),
          HomeNavItem(
            icon: Icons.person_outline,
            onPressed: () => context.pushByNamed(Routs.profile),
          ),
        ],
      );
}
