import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/product/init/theme/custom_color_scheme.dart';
import 'package:notes_app/product/init/theme/custom_theme.dart';
import 'package:notes_app/product/utils/constants/font_constants.dart';

/// Custom Light Theme
final class CustomLightTheme implements CustomTheme {
  /// Light theme for the app.
  @override
  ThemeData get themeData => ThemeData(
    useMaterial3: true,
    colorScheme: _colorScheme,
    fontFamily: FontConstants.fontFamily,
    elevatedButtonTheme: _elevatedButtonThemeData,
    inputDecorationTheme: _inputDecorationTheme,
    textTheme: _textTheme,
    textButtonTheme: _textButtonThemeData,
  );

  static const ColorScheme _colorScheme = CustomColorScheme.light();

  static ElevatedButtonThemeData get _elevatedButtonThemeData =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _colorScheme.onPrimary,
          foregroundColor: _colorScheme.surface,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0,
          ),
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 32,
          ).r,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(48).r,
          ),
        ),
      );

  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    labelStyle: TextStyle(
      color: _colorScheme.onSurface,
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
    ),
    floatingLabelStyle: TextStyle(
      color: _colorScheme.primary,
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
    ),
    filled: true,
    fillColor: _colorScheme.onSurfaceVariant,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8).r,
      borderSide: BorderSide.none,
    ),
    errorMaxLines: 3,
    contentPadding: const EdgeInsets.symmetric(
      vertical: 12,
      horizontal: 16,
    ).r,
  );

  static TextTheme get _textTheme => TextTheme(
    bodyLarge: TextStyle(
      color: _colorScheme.onSurface,
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    bodyMedium: TextStyle(
      color: _colorScheme.onSurface,
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
    ),
    titleLarge: TextStyle(
      color: _colorScheme.onSurface,
      fontSize: 20.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
    ),
    titleMedium: TextStyle(
      color: _colorScheme.onSurface,
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
    ),
    labelLarge: TextStyle(
      color: _colorScheme.onPrimary,
      fontSize: 14.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
    ),
  );

  static TextButtonThemeData get _textButtonThemeData => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: _colorScheme.onPrimary,
      textStyle: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
      ),
    ),
  );
}
