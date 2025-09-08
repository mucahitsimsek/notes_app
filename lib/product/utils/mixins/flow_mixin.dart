import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:notes_app/product/utils/extensions/custom_exceptions.dart';
import 'package:notes_app/product/utils/helpers/base_helper.dart';

mixin FlowMixin {
  Future<void> flow(
    FutureOr<void> Function() f, {
    bool showOverlay = true,
    VoidCallback? onLoading,
    VoidCallback? onLoaded,
    VoidCallback? onFinally,
    void Function(Object? error, StackTrace stackTrace)? onError,
    bool continueAfterTheError = false,
    bool showErrorMessage = true,
  }) async {
    try {
      onLoading?.call();

      final result = await f();

      onLoaded?.call();
      return result;
    } on Exception catch (error, stackTrace) {
      if (kDebugMode) log(error.toString(), stackTrace: stackTrace);

      if (onError != null) {
        onError(error, stackTrace);
        if (!continueAfterTheError) return;
      }

      if (showErrorMessage) {
        log('An error occurred: $error');
        _handleError(error);
      }
    } finally {
      onFinally?.call();
    }
  }

  void _handleError(Object? error) {
    if (error is NoInternetConnection) {
      BaseHelper.showSnackBar('Internet yok');
    }
  }
}
