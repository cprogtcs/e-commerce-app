import 'package:flutter/material.dart';
import '../util/app_helper.dart';

class MainScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  final bool isResponsive;

  const MainScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.appBar,
    this.isResponsive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: SafeArea(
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
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
