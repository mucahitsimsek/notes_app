import 'package:flutter/material.dart';

final class CustomColorScheme extends ColorScheme {
  const CustomColorScheme({
    required super.brightness,
    required super.primary,
    required super.onPrimary,
    required super.secondary,
    required super.onSecondary,
    required super.error,
    required super.onError,
    required super.surface,
    required super.onSurface,
    required super.tertiary,
    required super.onTertiary,
    super.onSurfaceVariant,
    super.onPrimaryContainer,
  });

  const CustomColorScheme.light()
    : this(
        brightness: Brightness.light,
        primary: const Color(0xFF292154),
        onPrimary: const Color(0xFF6B4EFF),
        secondary: const Color(0xFF292150),
        onSecondary: const Color(0xFF9990FF),
        error: const Color(0xFFB3261E),
        onError: const Color(0xFFFFFFFF),
        onSurface: const Color(0xFF1C1B1F),
        tertiary: const Color(0xFF72777A),
        onTertiary: const Color(0xFFE7E7FF),
        surface: const Color(0xFFF2F4F5),
        onSurfaceVariant: const Color(0xFFFFFFFF),
        onPrimaryContainer: const Color(0xFFF9F8FD),
      );

  const CustomColorScheme.dark()
    : this(
        brightness: Brightness.dark,
        primary: const Color(0xFF292154),
        onPrimary: const Color(0xFF6B4EFF),
        secondary: const Color(0xFF292150),
        onSecondary: const Color(0xFF9990FF),
        error: const Color(0xFFB3261E),
        onError: const Color(0xFFFFFFFF),
        onSurface: const Color(0xFF1C1B1F),
        tertiary: const Color(0xFF72777A),
        onTertiary: const Color(0xFFE7E7FF),
        surface: const Color(0xFFF2F4F5),
        onSurfaceVariant: const Color(0xFFFFFFFF),
      );
}
