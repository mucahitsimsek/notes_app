import 'package:flutter/material.dart';

extension MediaQueryExtension on BuildContext {
  EdgeInsets get mediaQueryPadding => MediaQuery.of(this).padding;
  Size get mediaQuerySize => MediaQuery.of(this).size;
  double get mediaQueryHeight => mediaQuerySize.height;
  double get mediaQueryWidth => mediaQuerySize.width;
}
