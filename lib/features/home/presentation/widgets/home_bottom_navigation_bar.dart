import 'package:flutter/material.dart';

import '../../../../core/theme/context_colors.dart';
import 'icons_down_app_bar.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  const HomeBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) => Container(
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(
          color: context.cardSurface.withValues(alpha: 0.9),
          border: Border(
            top: BorderSide(color: context.hairline, width: 1),
          ),
        ),
        child: const SafeArea(top: false, child: IconsDownAppBar()),
      );
}
