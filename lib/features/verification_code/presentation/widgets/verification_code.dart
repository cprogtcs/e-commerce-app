import 'package:flutter/material.dart';

class verificationcode extends StatelessWidget {
  const verificationcode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Verification code",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    );
  }
}
