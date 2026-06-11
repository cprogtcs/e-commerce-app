import 'package:flutter/material.dart';

class EnterEmailText extends StatelessWidget {
  const EnterEmailText({
    super.key,
    required this.emailController,
    this.onChanged,
  });

  final TextEditingController emailController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: emailController,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: "Enter email",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
