import 'package:flutter/material.dart';
import '../util/app_helper.dart';
import 'gradient_backdrop.dart';

class MainScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  final bool isResponsive;

  /// Use the warm white→peach auth backdrop (login, sign up, reset password).
  /// Defaults to the grouped-app gradient backdrop.
  final bool authBackdrop;

  /// Optional opaque surface override. When set, the gradient backdrop is
  /// skipped and this flat color is used instead.
  final Color? backgroundColor;

  const MainScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.appBar,
    this.isResponsive = true,
    this.authBackdrop = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = SafeArea(
      child: isResponsive
          ? Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 600),
                padding: EdgeInsets.symmetric(
                  horizontal: AppHelper.width(context) * 0.04,
                ),
                child: body,
              ),
            )
          : body,
    );

    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.transparent,
      appBar: appBar,
      extendBody: true,
      extendBodyBehindAppBar: appBar == null,
      body: backgroundColor != null
          ? content
          : GradientBackdrop(auth: authBackdrop, child: content),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
