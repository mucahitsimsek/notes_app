import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:notes_app/feature/login/view_model/login_view_model.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/constants/asset_constants.dart';
import 'package:notes_app/product/utils/extensions/asset_extensions.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/utils/extensions/media_query_extension.dart';
import 'package:notes_app/product/utils/validators/app_validators.dart';
import 'package:notes_app/product/widgets/app_bar/custom_app_bar.dart';
import 'package:notes_app/product/widgets/button/async_button.dart';
import 'package:notes_app/product/widgets/highlight_and_clickable_text.dart';
import 'package:notes_app/product/widgets/padding/app_padding.dart';
import 'package:notes_app/product/widgets/text_form_field/password_form_field.dart';

part 'mixin/login_view_mixin.dart';

@RoutePage()
final class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends BaseState<LoginView> with _LoginViewMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => viewModel,
      child: Scaffold(
        backgroundColor: context.colorScheme.onPrimaryContainer,
        appBar: CustomAppBar(
          title: LocaleKeys.login_loginAppBarTitle.tr(),
          backgroundColor: context.colorScheme.onPrimaryContainer,
        ),
        body: Padding(
          padding: const AppPadding.symmetricHorizontalRegular(),
          child: Column(
            children: [
              Gap(36.h),
              AssetConstants.noteTakingAppSvg.toSvg(),
              Gap(44.h),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: LocaleKeys.login_emailHintText.tr(),
                      ),
                      validator: AppValidators.validateEmail,
                    ),
                    Gap(16.h),
                    PasswordFormField(
                      controller: passwordController,
                      validator: AppValidators.validatePassword,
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
                width: context.mediaQueryWidth,
                onPressed: onLoginPressed,
                child: const Text(LocaleKeys.login_loginButton).tr(),
              ),
              Gap(context.mediaQueryPadding.bottom + 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
