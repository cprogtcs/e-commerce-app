import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class TextFieldEmil extends StatelessWidget {
  const TextFieldEmil({
    super.key,
    required this.emailController,
    this.onChanged,
  });

  final TextEditingController emailController;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: emailController,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: "Enter your email",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}