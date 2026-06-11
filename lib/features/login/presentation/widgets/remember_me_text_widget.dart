import 'package:flutter/material.dart';

class RememberMeTextWidget extends StatelessWidget {
  const RememberMeTextWidget({
    super.key,
    required this.isSwitched,
    this.onChanged,
  });

  final bool isSwitched;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Remember me",
          style: TextStyle(color: Color.fromARGB(255, 41, 13, 119)),
        ),
        Switch(
          activeColor: const Color.fromARGB(255, 2, 201, 9),
          value: isSwitched,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
