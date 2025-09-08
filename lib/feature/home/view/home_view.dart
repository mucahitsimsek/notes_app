import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:notes_app/feature/home/view_model/home_view_model.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/init/language/locale_keys.g.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/constants/asset_constants.dart';
import 'package:notes_app/product/utils/extensions/asset_extensions.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/utils/extensions/media_query_extension.dart';
import 'package:notes_app/product/utils/extensions/string_extensions.dart';
import 'package:notes_app/product/widgets/padding/app_padding.dart';

part 'mixin/home_view_mixin.dart';
part 'widgets/category_builder.dart';
part 'widgets/category_card.dart';
part 'widgets/home_app_bar.dart';

@RoutePage()
final class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends BaseState<HomeView> with _HomeViewMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _viewModel,
      child: Scaffold(
        backgroundColor: context.colorScheme.onPrimaryContainer,
        floatingActionButton: FloatingActionButton(
          backgroundColor: context.colorScheme.onPrimary,
          onPressed: onCreateNotePressed,
          child: const Icon(Icons.add),
        ),
        body: RefreshIndicator.adaptive(
          onRefresh: _viewModel.getCategories,
          edgeOffset: kToolbarHeight.h + 16.h,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(kToolbarHeight.h),
                    const _HomeAppBar(),
                    Gap(24.h),
                    Padding(
                      padding: const AppPadding.symmetricHorizontalRegular(),
                      child: Text(
                        LocaleKeys.home_notesDescription.tr(),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.primary.withValues(
                            alpha: .4,
                          ),
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: BlocBuilder<HomeViewModel, HomeState>(
                        builder: (context, state) {
                          final totalNoteCount = _totalNoteCount(
                            state.categories,
                          );
                          return Text(
                            LocaleKeys.home_totalNoteCountDescription
                                .tr()
                                .replaceIndexed([totalNoteCount.toString()]),
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13.sp,
                            ),
                          );
                        },
                      ),
                    ),
                    Gap(kToolbarHeight.h / 2),
                  ],
                ),
              ),
              const SliverToBoxAdapter(
                child: _CategoryBuilder(),
              ),
              SliverToBoxAdapter(
                child: Gap(context.mediaQueryPadding.bottom),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
