import 'package:flutter/material.dart';

import '../../../../core/widgets/app_text_form_field.dart';

class EnterUserNameTextFeild extends StatelessWidget {
  const EnterUserNameTextFeild({
    super.key,
    required this.usernameController,
  });

  final TextEditingController usernameController;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: usernameController,
      hintText: "Enter username",
    );
  }
}