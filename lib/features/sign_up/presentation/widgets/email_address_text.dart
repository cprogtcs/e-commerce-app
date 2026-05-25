import 'package:flutter/material.dart';

class emailaddresstext extends StatelessWidget {
  const emailaddresstext({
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
