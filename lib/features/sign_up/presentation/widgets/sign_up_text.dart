import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class SignUpText extends StatelessWidget {
  final VoidCallback? onPressed;
  const SignUpText({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).Sign_up,
        onPressed: onPressed,
      );
}
