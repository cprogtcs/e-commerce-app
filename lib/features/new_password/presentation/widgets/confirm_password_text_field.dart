import 'package:flutter/material.dart';
import '../../../../core/widgets/password_input_field.dart';
import '../../../../generated/l10n.dart';

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({
    super.key,
    required this.confirmPasswordController,
    this.onChanged,
  });

  final TextEditingController confirmPasswordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => PasswordInputField(
        controller: confirmPasswordController,
        hintText: S.of(context).confirm_Password,
        onChanged: onChanged,
      );
}
