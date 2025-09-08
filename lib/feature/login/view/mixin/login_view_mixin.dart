part of '../login_view.dart';

mixin _LoginViewMixin on BaseState<LoginView> {
  late final LoginViewModel _viewModel;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final GlobalKey<FormState> formKey;

  LoginViewModel get viewModel => _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = LoginViewModel(
      getIt.call(),
      getIt.call(),
    );
    _initControllers();
  }

  Future<void> onLoginPressed() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    await flow(
      () async {
        final userTokenResponse = await viewModel.login(
          emailController.text,
          passwordController.text,
        );
        if (userTokenResponse != null) {
          replaceAll([const HomeRoute()]);
        }
      },
    );
  }

  void onForgotPasswordPressed() {
    // Implement forgot password logic here
  }

  void _initControllers() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey(debugLabel: toString());
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
