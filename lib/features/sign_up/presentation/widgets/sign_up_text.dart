import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class signuptext extends StatelessWidget {
  const signuptext({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
    
      child: Container(
        height: 60,
        width: double.infinity,
    
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(15),
        ),
    
        child: const Center(
          child: Text(
            "Sign up",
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