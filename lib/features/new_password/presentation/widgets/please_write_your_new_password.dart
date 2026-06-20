import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class PleaseWriteYourNewPassword extends StatelessWidget {
  const PleaseWriteYourNewPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(S.of(context).please_write_new_password, style: AppTextStyles.subhead),
      );
}
