import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/feature/category_detail/view/category_detail_view.dart';
import 'package:notes_app/feature/create_note/view/create_note_view.dart';
import 'package:notes_app/feature/home/view/home_view.dart';
import 'package:notes_app/feature/login/view/login_view.dart';
import 'package:notes_app/feature/onboarding/view/onboarding_view.dart';
import 'package:notes_app/feature/register/view/register_view.dart';
import 'package:notes_app/feature/splash/view/splash_view.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: AppRouter._replaceRouteName)
class AppRouter extends RootStackRouter {
  AppRouter([GlobalKey<NavigatorState>? navigatorKey])
    : super(navigatorKey: navigatorKey);
  static const _replaceRouteName = 'View,Route';
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: SplashRoute.page,
      initial: true,
    ),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: RegisterRoute.page),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: CreateNoteRoute.page),
    AutoRoute(page: CategoryDetailRoute.page),
  ];
}
