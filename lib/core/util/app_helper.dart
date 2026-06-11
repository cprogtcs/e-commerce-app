import 'package:flutter/material.dart';

class AppHelper {
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;

  static bool isSmallScreen(BuildContext context) => width(context) < 600;
}
