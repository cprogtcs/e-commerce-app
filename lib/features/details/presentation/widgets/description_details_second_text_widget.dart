import 'package:flutter/material.dart';

class DescriptionDetailsSecondTextWidget extends StatelessWidget {
  const DescriptionDetailsSecondTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...",
      style: TextStyle(color: Colors.grey, fontSize: 14),
    );
  }
}