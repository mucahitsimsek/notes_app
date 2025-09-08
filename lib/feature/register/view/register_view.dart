import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:notes_app/feature/register/view_model/register_view_model.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/data/models/remote/request/auth/user_register_request_model.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/utils/extensions/media_query_extension.dart';
import 'package:notes_app/product/utils/validators/app_validators.dart';
import 'package:notes_app/product/widgets/app_bar/custom_app_bar.dart';
import 'package:notes_app/product/widgets/button/async_button.dart';
import 'package:notes_app/product/widgets/highlight_and_clickable_text.dart';
import 'package:notes_app/product/widgets/padding/app_padding.dart';
import 'package:notes_app/product/widgets/text_form_field/password_form_field.dart';

part 'mixin/register_view_mixin.dart';

@RoutePage()
final class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends BaseState<RegisterView>
    with _RegisterViewMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _viewModel,
      child: Scaffold(
        backgroundColor: context.colorScheme.onPrimaryContainer,
        appBar: CustomAppBar(
          title: LocaleKeys.register_registerAppBarTitle.tr(),
          backgroundColor: context.colorScheme.onPrimaryContainer,
        ),
        body: Padding(
          padding: const AppPadding.symmetricHorizontalRegular(),
          child: Column(
            children: [
              Gap(46.h),
              Form(
                key: _formKey,
                child: Wrap(
                  spacing: 16.w,
                  runSpacing: 16.h,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: LocaleKeys.register_username.tr(),
                      ),
                      validator: AppValidators.validateUsername,
                      controller: _usernameController,
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: LocaleKeys.login_emailHintText.tr(),
                      ),
                      validator: AppValidators.validateEmail,
                      controller: _emailController,
                    ),
                    PasswordFormField(
                      validator: AppValidators.validatePassword,
                      controller: _passwordController,
                    ),
                    PasswordFormField(
                      labelText: LocaleKeys.register_confirmPasswordHintText
                          .tr(),
                      validator: (value) =>
                          AppValidators.validateConfirmPassword(
                            value,
                            _passwordController.text,
                          ),
                      controller: _confirmPasswordController,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              HighlightAndClickableText(
                text: LocaleKeys.login_termsAndPrivacyText.tr(),
              ),
              Gap(18.h),
              AsyncButton(
                onPressed: onRegisterPressed,
                width: context.mediaQueryWidth,
                child: const Text(LocaleKeys.register_registerButton).tr(),
              ),
              Gap(context.mediaQueryPadding.bottom + 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
