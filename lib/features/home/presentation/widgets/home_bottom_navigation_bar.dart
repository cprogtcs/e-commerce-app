import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  const HomeBottomNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(15),
      ),
    
      child: IconsDownAppBar(),
    );
  }
}

class IconsDownAppBar extends StatelessWidget {
  const IconsDownAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.home)),
        
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.favorite_border_outlined),
        ),
        
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_outlined),
        ),
        
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.account_balance_wallet_outlined),
        ),
      ],
    );
  }
}
