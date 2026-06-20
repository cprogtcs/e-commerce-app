import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../generated/l10n.dart';
import '../widgets/splash_logo_mark.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.screenSurface,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SplashLogoMark(),
          const SizedBox(height: 24),
          Text('Laza', style: AppTextStyles.largeTitle),
          const SizedBox(height: 8),
          Text(S.of(context).welcome_to_laza, style: AppTextStyles.subhead),
        ],
      ),
    ),
  );
}
