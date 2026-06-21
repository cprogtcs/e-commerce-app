import 'package:flutter/material.dart';

/// A 58x58 rounded-14 product thumbnail with a soft two-stop gradient backdrop
/// and a centered glyph. Used by every cart item row.
class CartItemThumbnail extends StatelessWidget {
  final IconData icon;
  final List<Color> gradientColors;

  const CartItemThumbnail({
    super.key,
    required this.icon,
    required this.gradientColors,
  });

  /// Warm peach backdrop.
  static const List<Color> peach = [Color(0xFFFFE9D8), Color(0xFFFFD3B3)];

  /// Cool blue backdrop.
  static const List<Color> blue = [Color(0xFFE4ECFA), Color(0xFFCBD9F2)];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      width: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
      ),
      child: Icon(icon, size: 26, color: Colors.white),
    );
  }
}
