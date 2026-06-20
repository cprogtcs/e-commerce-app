import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class ResetPasswordButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const ResetPasswordButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).reset_Password,
        onPressed: onPressed,
      );
}
