import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class CheckoutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CheckoutButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).checkout,
        onPressed: onPressed,
      );
}
