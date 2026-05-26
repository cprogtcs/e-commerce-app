import 'package:flutter/material.dart';

class MassageTimer extends StatelessWidget {
  const MassageTimer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Text("00:20 - resend confirmation code.")],
    );
  }
}
