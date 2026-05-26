import 'package:flutter/material.dart';

class EnterPasswordControllerWidget extends StatelessWidget {
  const EnterPasswordControllerWidget({
    super.key,
    required this.passwordController,
  });

  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: passwordController,
      obscureText: true,
      onChanged: (value) {
      },
      decoration: InputDecoration(
        hintText: "Enter password",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}