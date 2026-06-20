import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class EnterPasswordControllerWidget extends StatelessWidget {
  const EnterPasswordControllerWidget({
    super.key,
    required this.passwordController,
    this.onChanged,
  });

  final TextEditingController passwordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => TextField(
        controller: passwordController,
        obscureText: true,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: S.of(context).enter_password,
          prefixIcon: const Icon(
            Icons.lock_outline,
            color: AppColors.textSecondary,
          ),
          suffixIcon: const Icon(
            Icons.visibility_off,
            color: AppColors.textSecondary,
          ),
        ),
      );
}
