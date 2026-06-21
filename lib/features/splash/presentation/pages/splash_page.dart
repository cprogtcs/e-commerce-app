import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../generated/l10n.dart';
import '../widgets/splash_logo_mark.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) context.goByName(Routs.signup);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.splash),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SplashLogoMark(),
            const SizedBox(height: 24),
            Text(
              'LAZA',
              style: AppTextStyles.largeTitle.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              S.of(context).welcome_to_laza,
              style: AppTextStyles.subhead.copyWith(
                color: const Color(0xE6FFFFFF),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
