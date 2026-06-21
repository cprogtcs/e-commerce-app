import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../widgets/splash_center_content.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    if (mounted) context.goByName(Routs.signup);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppGradients.splash),
          child: SizedBox.expand(
            child: Column(
              children: [
                const Expanded(child: SplashCenterContent()),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: AppHelper.height(context) * 0.06,
                  ),
                  child: const SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Colors.white,
                      backgroundColor: Color(0x66FFFFFF),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
