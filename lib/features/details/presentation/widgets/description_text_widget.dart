import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class DescriptionTextWidget extends StatelessWidget {
  const DescriptionTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Text(
        S.of(context).description_label,
        style: AppTextStyles.sectionTitle,
      );
}
