import 'package:flutter/material.dart';

class EnterPasswordText extends StatelessWidget {
  const EnterPasswordText({
    super.key,
    required this.passwordController,
    this.onChanged,
  });

  final TextEditingController passwordController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: passwordController,
      obscureText: true,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: "Enter password",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
