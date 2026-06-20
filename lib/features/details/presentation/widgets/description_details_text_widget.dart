import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';

class DescriptionDetailsTextWidget extends StatelessWidget {
  const DescriptionDetailsTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
        "The Nike Throwback Pullover Hoodie is made from premium French terry fabric that blends a performance feel with Read More..",
        style: AppTextStyles.bodyMuted,
      );
}
