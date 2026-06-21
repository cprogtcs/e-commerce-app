import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'glass_password_field.dart';

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({
    super.key,
    required this.confirmPasswordController,
    this.onChanged,
    this.isMatch = false,
  });

  final TextEditingController confirmPasswordController;
  final Function(String)? onChanged;
  final bool isMatch;

  @override
  Widget build(BuildContext context) => GlassPasswordField(
        controller: confirmPasswordController,
        hintText: S.of(context).confirm_Password,
        onChanged: onChanged,
        showMatch: isMatch,
      );
}
