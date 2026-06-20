import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class TextFieldEmil extends StatelessWidget {
  const TextFieldEmil({
    super.key,
    required this.emailController,
    this.onChanged,
  });

  final TextEditingController emailController;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => TextField(
        controller: emailController,
        onChanged: onChanged,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: S.of(context).Email_address,
          prefixIcon: Icon(
            Icons.mail_outline,
            color: AppColors.textSecondary,
          ),
        ),
      );
}
