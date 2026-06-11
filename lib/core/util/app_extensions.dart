import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NavigationExtension on BuildContext {
  void pushByNamed(String name, {Object? extra}) => pushNamed(name, extra: extra);
  void goByName(String name, {Object? extra}) => goNamed(name, extra: extra);
  void popPage() => pop();
}
