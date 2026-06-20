import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_caption.dart';
import '../../../../generated/l10n.dart';

class PasswordTextWidgetField extends StatelessWidget {
  final String passwordStrength;
  final Color passwordColor;

  const PasswordTextWidgetField({
    super.key,
    required this.passwordStrength,
    required this.passwordColor,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SectionCaption(S.of(context).new_Password),
          Text(
            passwordStrength,
            style: AppTextStyles.caption.copyWith(color: passwordColor),
          ),
        ],
      );
}
