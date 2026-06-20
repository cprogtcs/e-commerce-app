import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class TypeEmailAddress extends StatelessWidget {
  const TypeEmailAddress({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          S.of(context).Email_address,
          style: AppTextStyles.sectionHeader,
        ),
      );
}
