import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/feature/splash/view_model/splash_view_model.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/constants/asset_constants.dart';
import 'package:notes_app/product/utils/extensions/asset_extensions.dart';

part 'mixin/splash_view_mixin.dart';

@RoutePage()
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends BaseState<SplashView> with _SplashViewMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<SplashViewModel>(
      create: (context) => _viewModel,
      child: Scaffold(
        body: Center(child: AssetConstants.splashIconSvg.toSvg()),
      ),
    );
  }
}
