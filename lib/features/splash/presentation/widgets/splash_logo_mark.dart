import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Rounded gradient logo tile showing the brand initial ("L").
///
/// Uses the primaryLight -> primaryDark brand gradient on a 26-radius box.
class SplashLogoMark extends StatelessWidget {
  const SplashLogoMark({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(26),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryLight, AppColors.primaryDark],
      ),
    ),
    alignment: Alignment.center,
    child: Text(
      'L',
      style: TextStyle(
        fontSize: size * 0.5,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
  );
}
