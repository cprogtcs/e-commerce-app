import 'package:flutter/material.dart';
import '../../../../core/widgets/app_text_form_field.dart';

class EnterUserNameTextFeild extends StatelessWidget {
  const EnterUserNameTextFeild({
    super.key,
    required this.usernameController,
    this.onChanged,
  });

  final TextEditingController usernameController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: usernameController,
      hintText: "Enter username",
      onChanged: onChanged,
    );
  }
}
