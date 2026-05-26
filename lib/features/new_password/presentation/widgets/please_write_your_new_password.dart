import 'package:flutter/material.dart';

class PleaseWriteYourNewPassword extends StatelessWidget {
  const PleaseWriteYourNewPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Text("please write your new password")],
    );
  }
}
