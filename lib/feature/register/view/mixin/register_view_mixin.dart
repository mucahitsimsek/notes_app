part of '../register_view.dart';

mixin _RegisterViewMixin on BaseState<RegisterView> {
  late final RegisterViewModel _viewModel;
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  late final GlobalKey<FormState> _formKey;
  @override
  void initState() {
    super.initState();
    _viewModel = RegisterViewModel(getIt.call(), getIt.call());
    _initControllers();
  }

  Future<void> onRegisterPressed() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await flow(() async {
      final data = await _viewModel.register(
        UserRegisterRequestModel(
          username: _usernameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
      if (data == null) return;
      replaceAll([const HomeRoute()]);
    });
  }

  void _initControllers() {
    _usernameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _formKey = GlobalKey(debugLabel: toString());
  }

  void _disposeControllers() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
  }

  @override
  void dispose() {
    super.dispose();
    _disposeControllers();
  }
}
