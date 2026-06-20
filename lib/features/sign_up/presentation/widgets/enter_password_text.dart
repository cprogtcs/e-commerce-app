import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class EnterPasswordText extends StatelessWidget {
  EnterPasswordText({
    super.key,
    required this.passwordController,
    this.onChanged,
  });

  final TextEditingController passwordController;
  final Function(String)? onChanged;

  final ValueNotifier<bool> _obscure = ValueNotifier<bool>(true);

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: _obscure,
        builder: (context, obscure, _) => TextFormField(
          controller: passwordController,
          obscureText: obscure,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: S.of(context).enter_password,
            prefixIcon:
                const Icon(Icons.lock_outline, color: AppColors.textSecondary),
            suffixIcon: IconButton(
              onPressed: () => _obscure.value = !obscure,
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      );
}
