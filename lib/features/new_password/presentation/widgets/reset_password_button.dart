import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';

class resetpasswordbutton extends StatelessWidget {
  const resetpasswordbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,

      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextButton(
        onPressed: () {
          context.pushNamed(Routs.home);
        },
        child: const Center(
          child: Text(
            "Reset password",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
