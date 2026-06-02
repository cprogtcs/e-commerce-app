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
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
    
        IconButton(
          style: const ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(AppColors.gray),
          ),
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_outlined),
        ),
      ],
    );
  }
}