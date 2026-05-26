import 'package:flutter/material.dart';

class PleaseEnterYourDataToContinue extends StatelessWidget {
  const PleaseEnterYourDataToContinue({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Text("please enter your data to continue")],
    );
  }
}
