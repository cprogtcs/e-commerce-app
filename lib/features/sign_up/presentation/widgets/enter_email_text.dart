import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class EnterEmailText extends StatelessWidget {
  const EnterEmailText({
    super.key,
    required this.emailController,
    this.onChanged,
  });

  final TextEditingController emailController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: emailController,
        onChanged: onChanged,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: S.of(context).enter_email,
          prefixIcon:
              const Icon(Icons.mail_outline, color: AppColors.textSecondary),
        ),
      );
}
