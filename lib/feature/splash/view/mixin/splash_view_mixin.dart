part of '../splash_view.dart';

mixin _SplashViewMixin on BaseState<SplashView> {
  late final SplashViewModel _viewModel;

  @override
  void initState() {
    _viewModel = SplashViewModel(getIt.call(), getIt.call());
    Future.delayed(const Duration(seconds: 2), () {
      flow(
        () async {
          if (_viewModel.token != null && _viewModel.token?.token != null) {
            // final isLoggedIn = await _viewModel.isLoggedIn();
            // if (!isLoggedIn) return;
            replaceAll([const HomeRoute()]);
          } else {
            replaceAll([const OnboardingRoute()]);
          }
        },
        onError: (error, stackTrace) => replaceAll([const OnboardingRoute()]),
        continueAfterTheError: true,
      );
    });
    super.initState();
  }
}
