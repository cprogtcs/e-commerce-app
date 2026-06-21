import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';

/// Translucent rounded "glass" password field shared by both the new-password
/// and confirm-password rows on the New Password screen.
///
/// Renders a leading grey [Icons.lock_outline], masked dots, and either a
/// trailing grey visibility toggle or — when [showMatch] is true — a green
/// [Icons.check_circle] indicating the two passwords match. The obscure flag is
/// kept as local UI state via a [ValueNotifier] so toggling never lifts state
/// into the bloc.
class GlassPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  /// When true, shows a green check instead of the visibility toggle.
  final bool showMatch;

  const GlassPasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChanged,
    this.showMatch = false,
  });

  @override
  State<GlassPasswordField> createState() => _GlassPasswordFieldState();
}

class _GlassPasswordFieldState extends State<GlassPasswordField> {
  final ValueNotifier<bool> _obscure = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _obscure.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: AppGradients.glassFill,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppGradients.glassBorder, width: 1),
          boxShadow: AppGradients.glassShadow,
        ),
        child: ValueListenableBuilder<bool>(
          valueListenable: _obscure,
          builder: (context, isObscured, _) => TextField(
            controller: widget.controller,
            onChanged: widget.onChanged,
            obscureText: isObscured,
            decoration: InputDecoration(
              hintText: widget.hintText,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              prefixIcon:
                  const Icon(Icons.lock_outline, color: AppColors.textSecondary),
              suffixIcon: widget.showMatch
                  ? const Icon(Icons.check_circle, color: AppColors.green)
                  : IconButton(
                      onPressed: () => _obscure.value = !_obscure.value,
                      icon: Icon(
                        isObscured ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.textSecondary,
                      ),
                    ),
            ),
          ),
        ),
      );
}
