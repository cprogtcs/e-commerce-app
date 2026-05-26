import 'package:flutter/material.dart';

class PasswordTextWidgetColorAndStrength extends StatelessWidget {
  final String passwordStrength;
  final Color passwordColor;

  const PasswordTextWidgetColorAndStrength({
    super.key,
    required this.passwordStrength,
    required this.passwordColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
        Text(
          passwordStrength,
          style: TextStyle(color: passwordColor, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
