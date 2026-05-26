import 'package:flutter/material.dart';

class HelloTextWidget extends StatelessWidget {
  const HelloTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Hello",
      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    );
  }
}
