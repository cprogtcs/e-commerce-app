import 'package:flutter/material.dart';

/// Rounded translucent "glass" logo tile showing the brand initial ("L").
///
/// Sits on the warm orange splash gradient, so it uses a frosted white fill
/// with a soft inner highlight to read as glass — matching the design kit.
class SplashLogoMark extends StatelessWidget {
  const SplashLogoMark({super.key, this.size = 100});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      color: const Color(0x38FFFFFF),
      border: Border.all(color: const Color(0x59FFFFFF), width: 1),
      boxShadow: const [
        BoxShadow(
          color: Color(0x4D7A3200),
          blurRadius: 44,
          offset: Offset(0, 20),
          spreadRadius: -10,
        ),
      ],
    ),
    alignment: Alignment.center,
    child: Text(
      'L',
      style: TextStyle(
        fontSize: size * 0.52,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
  );
}
