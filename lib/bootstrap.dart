import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/inject_items.dart';
import 'package:notes_app/product/utils/observers/bloc_observer.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await EasyLocalization.ensureInitialized();
      await Hive.initFlutter();

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      const errorName = 'FlutterError.onError';
      FlutterError.onError = (details) {
        log(
          details.exceptionAsString(),
          stackTrace: details.stack,
          name: errorName,
          time: DateTime.now(),
        );
      };

      configureDependencies();

      await InjectItems.appLocalRepository.init();
      await InjectItems.productNetworkManager.init(
        InjectItems.appLocalRepository,
      );
      await InjectItems.notebookRepository.init();

      runApp(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('tr')],
          path: 'assets/translations',
          child: await builder(),
        ),
      );

      Bloc.observer = AppBlocObserver();
    },
    (error, stackTrace) {
      const errorName = 'runZonedGuarded';
      log(
        error.toString(),
        stackTrace: stackTrace,
        level: 1200,
        name: errorName,
      );
    },
  );
}
