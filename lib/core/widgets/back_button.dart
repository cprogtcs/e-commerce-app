import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.bottomLeft,
      child: IconButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColors.gray),
        ),
        onPressed: () {
          context.pop();
        },
        icon: const Icon(Icons.arrow_back_ios_rounded),
      ),
    );
  }
}
