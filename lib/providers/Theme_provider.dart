import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  // Initial state is ThemeMode.system
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  ThemeMode _stringToThemeMode(String mode) {
    switch (mode) {
      case "Light":
        return ThemeMode.light;
      case "Dark":
        return ThemeMode.dark;
      case "System":
      default:
      // Default to ThemeMode.system if the string is unrecognized
        return ThemeMode.system;
    }
  }

  void updateTheme(String selectedMode) {
    final newMode = _stringToThemeMode(selectedMode);

    // Optimization: Only update and notify listeners if the mode has actually changed
    if (_themeMode != newMode) {
      _themeMode = newMode;
      notifyListeners();

      // NOTE: This is where you would typically add code to persist
      // the user's preference (e.g., using SharedPreferences).
    }
  }
}