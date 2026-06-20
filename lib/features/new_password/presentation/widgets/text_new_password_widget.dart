import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class TextNewPasswordWidget extends StatelessWidget {
  const TextNewPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          S.of(context).new_Password,
          style: AppTextStyles.largeTitle,
        ),
      );
}
