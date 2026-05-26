import 'package:flutter/material.dart';

class ConfirmPasswordwidget extends StatelessWidget {
  const ConfirmPasswordwidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: AlignmentGeometry.bottomLeft,
      child: Text(
        "confirm password",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
