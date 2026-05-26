import 'package:flutter/material.dart';

class SwitchButton extends StatefulWidget {
  const SwitchButton({super.key});

  @override
  State<SwitchButton> createState() => _SwitchButtonState();
}

class _SwitchButtonState extends State<SwitchButton> {
  bool isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Switch(
      activeColor: const Color.fromARGB(255, 2, 201, 9),
      value: isSwitched,

      onChanged: (value) {
        isSwitched = value;
      },
    );
  }
}
