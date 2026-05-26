import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ButtonAppBarWidget extends StatelessWidget {
  const ButtonAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(AppColors.gray),
          ),
          onPressed: () {},
          icon: const Icon(Icons.list_outlined),
        ),
    
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(AppColors.gray),
          ),
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_rounded),
        ),
      ],
    );
  }
}