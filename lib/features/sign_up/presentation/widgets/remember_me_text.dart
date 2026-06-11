import 'package:ecommerce_app/features/sign_up/presentation/widgets/switch_button.dart';
import 'package:flutter/material.dart';

class RememberMeText extends StatelessWidget {
  final bool isSwitched;
  final Function(bool)? onChanged;

  const RememberMeText({
    super.key,
    this.isSwitched = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Remember me",
          style: TextStyle(color: Color.fromARGB(255, 36, 18, 117)),
        ),
        Switch(
          value: isSwitched,
          onChanged: onChanged,
          activeColor: Colors.green,
        ),
      ],
    );
  }
}
