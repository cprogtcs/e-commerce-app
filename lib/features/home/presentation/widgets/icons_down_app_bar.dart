import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../generated/l10n.dart';
import 'home_nav_item.dart';

class IconsDownAppBar extends StatelessWidget {
  const IconsDownAppBar({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          HomeNavItem(icon: Icons.home, isActive: true, onPressed: () {}),
          HomeNavItem(
            icon: Icons.favorite_border,
            label: S.of(context).wishlist,
            onPressed: () {},
          ),
          HomeNavItem(
            icon: Icons.shopping_bag_outlined,
            label: S.of(context).cart,
            onPressed: () => context.pushByNamed(Routs.cart),
          ),
          HomeNavItem(
            icon: Icons.person_outline,
            label: S.of(context).profile,
            onPressed: () => context.pushByNamed(Routs.profile),
          ),
        ],
      );
}
