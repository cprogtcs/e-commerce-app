import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../di/dependency_injection.dart';

/// App-wide theme mode holder. A simple UI toggle persisted across sessions.
///
/// Lives outside the feature layer because the whole [MaterialApp] listens to
/// it, while the profile dark-mode switch only flips it.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController._() : super(_readInitialMode());

  static final ThemeController instance = ThemeController._();

  static const String _storageKey = 'is_dark_mode';

  static SharedPreferences get _prefs => getIt<SharedPreferences>();

  static ThemeMode _readInitialMode() =>
      (_prefs.getBool(_storageKey) ?? false) ? ThemeMode.dark : ThemeMode.light;

  bool get isDarkMode => value == ThemeMode.dark;

  Future<void> setDarkMode(bool isDark) async {
    value = isDark ? ThemeMode.dark : ThemeMode.light;
    await _prefs.setBool(_storageKey, isDark);
  }
}
