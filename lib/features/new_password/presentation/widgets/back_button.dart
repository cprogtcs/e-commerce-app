import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/theme/app_colors.dart';

class backbutton extends StatelessWidget {
  const backbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.bottomLeft,
      child: IconButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(AppColors.gray),
        ),
        onPressed: () {},
        icon: const Icon(Icons.arrow_back_ios_rounded),
      ),
    );
  }
}
