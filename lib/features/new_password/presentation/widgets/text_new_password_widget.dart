import 'package:flutter/material.dart';

class TextNewPasswordWidget extends StatelessWidget {
  const TextNewPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "New password",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    );
  }
}
