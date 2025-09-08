import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef AsyncCallback = Future<void> Function();

final class AsyncButton extends StatefulWidget {
  const AsyncButton({
    required this.onPressed,
    required this.child,
    super.key,
    this.width,
    this.style,
    this.height,
  });

  final AsyncCallback onPressed;
  final Widget child;
  final double? width;
  final double? height;
  final ButtonStyle? style;

  @override
  State<AsyncButton> createState() => _AsyncButtonState();
}

class _AsyncButtonState extends State<AsyncButton> {
  bool _isLoading = false;
  double? _buttonHeight;
  final GlobalKey _key = GlobalKey();

  Future<void> _handlePress() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      await widget.onPressed();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_buttonHeight == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context = _key.currentContext;
        if (context != null && mounted) {
          final h = context.size?.height;
          if (h != null) setState(() => _buttonHeight = h);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height ?? _buttonHeight,
      child: ElevatedButton(
        key: _key,
        onPressed: _isLoading ? null : _handlePress,
        style: widget.style,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: _isLoading
              ? SizedBox(
                  key: const ValueKey('loading'),
                  width: 18.w,
                  height: 18.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : SizedBox(
                  key: const ValueKey('text'),
                  child: widget.child,
                ),
        ),
      ),
    );
  }
}
