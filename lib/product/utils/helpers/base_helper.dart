import 'package:flutter/material.dart';
import 'package:notes_app/main.dart';

final class BaseHelper {
  static void showSnackBar(String message) {
    final ctx = rootNavigatorKey.currentContext;
    if (ctx == null) return;

    ScaffoldMessenger.of(ctx)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
  }
}
