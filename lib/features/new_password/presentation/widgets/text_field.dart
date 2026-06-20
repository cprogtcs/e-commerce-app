import 'package:flutter/material.dart';
import '../../../../core/widgets/password_input_field.dart';
import '../../../../generated/l10n.dart';

class textfield extends StatelessWidget {
  const textfield({
    super.key,
    required this.passwordController,
    this.onChanged,
  });

  final TextEditingController passwordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => PasswordInputField(
        controller: passwordController,
        hintText: S.of(context).enter_password,
        onChanged: onChanged,
      );
}
