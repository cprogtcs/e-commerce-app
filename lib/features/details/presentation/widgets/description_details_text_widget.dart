import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class DescriptionDetailsTextWidget extends StatelessWidget {
  const DescriptionDetailsTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
      "The Nike Throwback Pullover Hoodie is made from premium French terry fabric that blends a performance feel with Read More..",
      style: TextStyle(fontSize: 15, color: AppColors.grey),
    );
  }
}