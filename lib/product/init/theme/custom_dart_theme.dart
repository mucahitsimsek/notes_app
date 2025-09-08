import 'package:flutter/material.dart';
import 'package:notes_app/product/init/theme/custom_color_scheme.dart';
import 'package:notes_app/product/init/theme/custom_theme.dart';

/// Custom Dark Theme
final class CustomDarkTheme implements CustomTheme {
  /// Dark theme for the app.
  @override
  ThemeData get themeData => ThemeData(
    useMaterial3: true,
    colorScheme: const CustomColorScheme.dark(),
  );
}
