import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';

class HighlightAndClickableText extends StatelessWidget {
  const HighlightAndClickableText({
    required this.text,
    this.highlightedStyle,
    this.normalStyle,
    this.onTap,
    this.maxLines,
    this.textAlign,
    this.overflow,
    super.key,
  });
  final String text;
  final TextStyle? highlightedStyle;
  final TextStyle? normalStyle;
  final void Function(String? value)? onTap;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final defaultHighlightedStyle =
        highlightedStyle ??
        context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.02,
          fontSize: 12.sp,
        );

    final defaultNormalStyle =
        normalStyle ??
        context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.primary,
          fontWeight: FontWeight.w400,
          fontSize: 12.sp,
        );

    return Text.rich(
      TextSpan(
        children: _buildSpans(defaultNormalStyle, defaultHighlightedStyle),
      ),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.center,
      overflow: overflow,
    );
  }

  List<TextSpan> _buildSpans(
    TextStyle? defaultNormalStyle,
    TextStyle? defaultHighlightedStyle,
  ) {
    final pattern = RegExp('&&(.*?)&&');
    final matches = pattern.allMatches(text);
    final spans = <TextSpan>[];
    var lastMatchEnd = 0;

    for (final match in matches) {
      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(
            text: text.substring(lastMatchEnd, match.start),
            style: defaultNormalStyle,
          ),
        );
      }

      spans.add(
        TextSpan(
          text: match.group(1),
          style: defaultHighlightedStyle,
          recognizer: onTap != null
              ? (TapGestureRecognizer()..onTap = () => onTap!(match.group(1)))
              : null,
        ),
      );

      lastMatchEnd = match.end;
    }

    if (lastMatchEnd < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(lastMatchEnd),
          style: defaultNormalStyle,
        ),
      );
    }

    return spans;
  }
}
