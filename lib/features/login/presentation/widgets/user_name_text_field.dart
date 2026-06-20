import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class usernametextfield extends StatelessWidget {
  const usernametextfield({
    super.key,
    required this.usernameController,
    this.onChanged,
  });

  final TextEditingController usernameController;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) => TextField(
        controller: usernameController,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: S.of(context).enter_username,
          prefixIcon: const Icon(
            Icons.person,
            color: AppColors.textSecondary,
          ),
        ),
      );
}
