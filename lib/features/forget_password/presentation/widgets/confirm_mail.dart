import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';

class confirmmail extends StatelessWidget {
  const confirmmail({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextButton(
        onPressed: () {
          context.pushNamed(Routs.verification_code);
        },
        child: const Center(
          child: Text(
            "Confirm Mail",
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