import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../generated/l10n.dart';

/// Glass email input for the Forgot Password screen: a rounded-15 translucent
/// white surface with a hairline border, soft shadow and a leading grey
/// `mail` icon.
class TextFieldEmil extends StatelessWidget {
  const TextFieldEmil({
    super.key,
    required this.emailController,
    this.onChanged,
  });

  final TextEditingController emailController;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppGradients.glassFill,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppGradients.glassBorder),
          boxShadow: AppGradients.glassShadow,
        ),
        child: TextField(
          controller: emailController,
          onChanged: onChanged,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: S.of(context).Email_address,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            prefixIcon: Icon(
              Icons.mail_outline,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      );
}
