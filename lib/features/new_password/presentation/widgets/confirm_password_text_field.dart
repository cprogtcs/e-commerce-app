import 'package:flutter/material.dart';

class ConfirmPasswordTextField extends StatelessWidget {
  const ConfirmPasswordTextField({
    super.key,
    required this.confirmPasswordController,
    this.onChanged,
  });

  final TextEditingController confirmPasswordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: confirmPasswordController,
      onChanged: onChanged,
      obscureText: true,
      decoration: InputDecoration(
        hintText: "confirm password",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
