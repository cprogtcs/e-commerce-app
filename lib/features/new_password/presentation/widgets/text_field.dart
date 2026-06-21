import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'glass_password_field.dart';

class NewPasswordTextField extends StatelessWidget {
  const NewPasswordTextField({
    super.key,
    required this.passwordController,
    this.onChanged,
  });

  final TextEditingController passwordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => GlassPasswordField(
        controller: passwordController,
        hintText: S.of(context).enter_password,
        onChanged: onChanged,
      );
}
