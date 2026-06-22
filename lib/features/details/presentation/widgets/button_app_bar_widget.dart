import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_extensions.dart';
import 'frosted_circle_button_widget.dart';

class ButtonAppBarWidget extends StatelessWidget {
  const ButtonAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FrostedCircleButtonWidget(
            icon: Icons.arrow_back_ios_new,
            iconColor: AppColors.primary,
            onPressed: () => context.popPage(),
          ),
          const FrostedCircleButtonWidget(
            icon: Icons.favorite,
            iconColor: AppColors.red,
          ),
        ],
      );
}
