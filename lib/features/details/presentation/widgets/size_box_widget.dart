import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SizeBoxWidget extends StatelessWidget {
  final String text;

  const SizeBoxWidget({
    super.key,
    required this.text, required String size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
