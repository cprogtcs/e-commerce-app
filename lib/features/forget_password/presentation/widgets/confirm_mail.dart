import 'package:flutter/material.dart';

import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class ConfirmMail extends StatelessWidget {
  const ConfirmMail({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).confirm_mail,
        onPressed: onPressed,
        isLoading: isLoading,
      );
}
