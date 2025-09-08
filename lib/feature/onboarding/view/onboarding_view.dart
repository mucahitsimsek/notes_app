import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/constants/asset_constants.dart';
import 'package:notes_app/product/utils/extensions/asset_extensions.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/widgets/highlight_and_clickable_text.dart';
import 'package:notes_app/product/widgets/padding/app_padding.dart';

part 'mixin/onboarding_view_mixin.dart';

@RoutePage()
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends BaseState<OnboardingView>
    with OnboardingViewMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Gap(kToolbarHeight.h + 44.h),
              AssetConstants.noteTakingAppSvg.toSvg(),
              Gap(40.h),
              Image.asset(
                AssetConstants.onboardingNotebookPng,
                width: 220.w,
                height: 220.w,
              ),
              Gap(120.h),
              Padding(
                padding: const AppPadding.symmetricHorizontalRegular(),
                child: Text(
                  LocaleKeys.onboarding_title,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ).tr(),
              ),
              Gap(120.h),
              ElevatedButton(
                onPressed: navigateToCreateAccount,
                child: const Text(
                  LocaleKeys.onboarding_createAccountButton,
                ).tr(),
              ),
              Gap(24.h),
              HighlightAndClickableText(
                text: LocaleKeys.onboarding_haveAccount.tr(),
                onTap: (_) => navigateToLogin(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
