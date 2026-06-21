import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ProfileTopBar extends StatelessWidget {
  const ProfileTopBar({super.key});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          S.of(context).profile,
          style: AppTextStyles.largeTitle.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}
