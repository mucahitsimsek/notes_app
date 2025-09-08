import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  AppBlocObserver();

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    log('onCreate(${bloc.runtimeType})', name: 'AppBlocObserver');
    super.onCreate(bloc);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log(
      'onError(${bloc.runtimeType}, $error, $stackTrace)',
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      name: 'AppBlocObserver',
    );
    super.onError(bloc, error, stackTrace);
  }
}
