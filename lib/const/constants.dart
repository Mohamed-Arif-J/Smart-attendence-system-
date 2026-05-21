import 'package:flutter/material.dart';

class AppConstants {
  static Color primaryColor(BuildContext context) =>
      Theme.of(context).colorScheme.primary;

  static Color secondaryColor(BuildContext context) =>
      Theme.of(context).colorScheme.secondary;

  static Color textColor(BuildContext context) =>
      Theme.of(context).colorScheme.onBackground;

  static Color appbarBg(BuildContext context) =>
      Theme.of(context).appBarTheme.backgroundColor ??
          Theme.of(context).colorScheme.primary;

  static Color btSubmit(BuildContext context) => Colors.blue;

  static Color btInfo(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.yellow.shade200
          : Colors.yellowAccent;

  static Color btWarning(BuildContext context) => Colors.redAccent;

  static Color border(BuildContext context) =>
      Theme.of(context).dividerColor;

  static Color icons(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.purpleAccent
          : Colors.purple;

  static Color container(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.white10
          : Colors.black12;

  // ----------------------------------------------------------
  //  BOTTOM SHEET COLORS
  // ----------------------------------------------------------

  /// Background color of Bottom Sheet (Used to fix the white background issue)
  static Color bottomSheetBg(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1E1E1E) // dark gray
          : const Color(0xFFF4F4F4); // light gray

  /// Text color inside the Bottom Sheet
  static Color bottomSheetText(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;

  /// Icon color inside the Bottom Sheet
  static Color bottomSheetIcon(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.white70
          : Colors.black87;
}

class AppTextStyle {
  static TextStyle heading(BuildContext context) => TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onBackground,
  );

  static TextStyle body(BuildContext context) => TextStyle(
    fontSize: 16,
    color: Theme.of(context).colorScheme.onBackground,
  );
}