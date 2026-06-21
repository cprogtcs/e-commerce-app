import 'package:flutter/material.dart';

import '../theme/app_gradients.dart';

/// Paints Laza's signature screen backdrop — a light (or dark) linear base with
/// a soft orange radial glow layered on top — behind its [child].
///
/// Used by [MainScaffold] so every screen inherits the gradient look without
/// repeating the stack. Switch the warm auth variant on with [auth].
class GradientBackdrop extends StatelessWidget {
  final Widget child;

  /// Use the warm white→peach auth backdrop instead of the grouped-app one.
  final bool auth;

  const GradientBackdrop({super.key, required this.child, this.auth = false});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Gradient base = isDark
        ? AppGradients.darkBackground
        : (auth ? AppGradients.authBackground : AppGradients.appBackground);

    return DecoratedBox(
      decoration: BoxDecoration(gradient: base),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: isDark ? null : AppGradients.topGlow,
        ),
        child: child,
      ),
    );
  }
}
