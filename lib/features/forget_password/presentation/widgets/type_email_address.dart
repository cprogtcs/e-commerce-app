import 'package:flutter/material.dart';

class TypeEmailAddress extends StatelessWidget {
  const TypeEmailAddress({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: AlignmentGeometry.bottomLeft,
      child: Text(
        "Email address",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}