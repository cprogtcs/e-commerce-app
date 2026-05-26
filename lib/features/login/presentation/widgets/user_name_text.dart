import 'package:flutter/material.dart';

class UserNameText extends StatelessWidget {
  const UserNameText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.bottomLeft,
      child: Text(
        "Username",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
