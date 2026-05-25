import 'package:flutter/material.dart';

class confirmpasswordtextfield extends StatelessWidget {
  const confirmpasswordtextfield({
    super.key,
    required this.confirmPasswordController,
  });

  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: confirmPasswordController,
      decoration: InputDecoration(
        hintText: "confirm password",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
