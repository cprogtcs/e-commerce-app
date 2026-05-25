import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';

class loginbutton extends StatelessWidget {
  const loginbutton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: IconButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColors.gray),
        ),
        onPressed: () {
          context.go('/login');
        },
        icon: const Icon(Icons.arrow_back_ios_rounded),
      ),
    );
  }
}
