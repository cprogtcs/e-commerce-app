import 'package:flutter/material.dart';

import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class ConfirmCode extends StatelessWidget {
  const ConfirmCode({
    super.key,
    this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).confirm_code,
        onPressed: onPressed,
        isLoading: isLoading,
      );
}
