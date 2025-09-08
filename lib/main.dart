import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/bootstrap.dart';
import 'package:notes_app/product/init/theme/custom_dart_theme.dart';
import 'package:notes_app/product/init/theme/custom_light_theme.dart';
import 'package:notes_app/product/navigation/app_router.dart';

void main() => bootstrap(() => const MyApp());

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final AppRouter _appRouter = AppRouter(rootNavigatorKey);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, child) {
        return GestureDetector(
          onTap: () {
            final currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: MaterialApp.router(
            routerConfig: _appRouter.config(),
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.light,
            theme: CustomLightTheme().themeData,
            darkTheme: CustomDarkTheme().themeData,
          ),
        );
      },
    );
  }
}
