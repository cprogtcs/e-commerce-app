import 'package:flutter/material.dart';

import 'forgot_password_text.dart';
import 'remember_me_text_widget.dart';

/// Single row pairing the "Remember me" check (left) with the
/// "Forgot Password?" link (right), matching the iOS login mockup.
class RememberForgotRow extends StatelessWidget {
  const RememberForgotRow({
    super.key,
    required this.isSwitched,
    this.onChanged,
  });

  final bool isSwitched;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RememberMeTextWidget(isSwitched: isSwitched, onChanged: onChanged),
          const ForgotPasswordText(),
        ],
      );
}
