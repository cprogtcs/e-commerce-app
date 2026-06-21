import 'package:flutter/material.dart';

/// Soft peach gradient shared across the product-details screen: the large
/// image header backdrop and the active thumbnail / size selection states.
///
/// Centralized here so the warm `#FFE9D8 → #FFC9A3` wash is defined once and
/// reused, rather than re-created by hand in each widget.
class DetailsPeachGradient {
  DetailsPeachGradient._();

  static const LinearGradient surface = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFE9D8), Color(0xFFFFC9A3)],
  );
}
