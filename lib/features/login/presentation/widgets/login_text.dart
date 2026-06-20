import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class LoginText extends StatelessWidget {
  final VoidCallback? onPressed;
  const LoginText({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).login,
        onPressed: onPressed,
      );
}
