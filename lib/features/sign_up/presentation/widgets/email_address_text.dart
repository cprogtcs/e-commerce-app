import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class EmailAddressText extends StatelessWidget {
  const EmailAddressText({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          S.of(context).Email_address,
          style: AppTextStyles.sectionTitle,
        ),
      );
}
