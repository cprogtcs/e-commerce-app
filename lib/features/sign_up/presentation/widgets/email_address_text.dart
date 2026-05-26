import 'package:flutter/material.dart';

class EmailAddressText extends StatelessWidget {
  const EmailAddressText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.bottomLeft,
      child: Text(
        "Email Address",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
