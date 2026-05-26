import 'package:flutter/material.dart';

class WelcomeTextAppBarWidget extends StatelessWidget {
  const WelcomeTextAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Welcome",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    );
  }
}

