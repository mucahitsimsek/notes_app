part of '../onboarding_view.dart';

mixin OnboardingViewMixin on BaseState<OnboardingView> {
  void navigateToLogin() {
    push(const LoginRoute());
  }

  void navigateToCreateAccount() {
    push(const RegisterRoute());
  }
}
