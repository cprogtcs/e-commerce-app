import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Reusable iOS-styled password input: filled field with a leading
/// [Icons.lock_outline] glyph and a trailing visibility toggle.
///
/// Keeps the obscure flag as local UI state via a [ValueNotifier] so the
/// toggle works without lifting state into a bloc.
class PasswordInputField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const PasswordInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
  });

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  final ValueNotifier<bool> _obscure = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _obscure.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: _obscure,
        builder: (context, isObscured, _) => TextField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          obscureText: isObscured,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: const Icon(Icons.lock_outline, color: AppColors.textSecondary),
            suffixIcon: IconButton(
              onPressed: () => _obscure.value = !_obscure.value,
              icon: Icon(
                isObscured ? Icons.visibility_off : Icons.visibility,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      );
}
