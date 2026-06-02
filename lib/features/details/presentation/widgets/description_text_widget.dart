import 'package:flutter/material.dart';

class DescriptionTextWidget extends StatelessWidget {
  const DescriptionTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Description",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
