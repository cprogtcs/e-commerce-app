import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../login/presentation/blocs/login_bloc.dart';

/// iOS-styled password-strength indicator: three rounded segments on a muted
/// fill track. The number of filled segments and their color reflect the
/// bloc-driven [PasswordStrength].
class PasswordStrengthBars extends StatelessWidget {
  const PasswordStrengthBars({
    super.key,
    required this.passwordStrength,
    required this.passwordColor,
  });

  final PasswordStrength passwordStrength;
  final Color passwordColor;

  int get _filledSegments {
    switch (passwordStrength) {
      case PasswordStrength.weak:
        return 1;
      case PasswordStrength.normal:
        return 2;
      case PasswordStrength.strong:
        return 3;
      case PasswordStrength.none:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) => Row(
        children: List.generate(3, (index) {
          final isFilled = index < _filledSegments;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: index < 2 ? 6 : 0),
              decoration: BoxDecoration(
                color: isFilled ? passwordColor : AppColors.fill,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      );
}
