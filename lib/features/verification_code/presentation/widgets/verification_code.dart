import 'package:flutter/material.dart';

class VerificationCode extends StatelessWidget {
  const VerificationCode({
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
