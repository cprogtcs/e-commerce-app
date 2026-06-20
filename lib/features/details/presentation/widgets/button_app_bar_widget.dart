import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'frosted_circle_button_widget.dart';

class ButtonAppBarWidget extends StatelessWidget {
  const ButtonAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        FrostedCircleButtonWidget(
          icon: Icons.arrow_back_ios_new,
          iconColor: AppColors.primary,
        ),
        FrostedCircleButtonWidget(
          icon: Icons.favorite,
          iconColor: AppColors.red,
        ),
      ],
    );
  }
}
