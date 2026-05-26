import 'package:ecommerce_app/features/sign_up/presentation/widgets/switch_button.dart';
import 'package:flutter/material.dart';

class RememberMeText extends StatelessWidget {
  const RememberMeText({
    super.key,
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
        SwitchButton(),
      ],
    );
  }
}
