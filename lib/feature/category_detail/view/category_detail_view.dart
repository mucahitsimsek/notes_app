import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:notes_app/feature/category_detail/view_model/category_detail_view_model.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/navigation/app_router.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/widgets/app_bar/custom_app_bar.dart';

part 'mixin/category_detail_mixin.dart';
part 'widgets/category_detail_builder.dart';

@RoutePage()
class CategoryDetailView extends StatefulWidget {
  const CategoryDetailView({
    required this.category,
    super.key,
  });

  final LocaleCategoryModel category;

  @override
  State<CategoryDetailView> createState() => _CategoryDetailViewState();
}

class _CategoryDetailViewState extends BaseState<CategoryDetailView>
    with _CategoryDetailMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _viewModel,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: context.colorScheme.onPrimary,
          onPressed: onCreateNotePressed,
          child: const Icon(Icons.add),
        ),
        appBar: CustomAppBar(
          title: widget.category.categoryCode?.title,
          backgroundColor: context.colorScheme.onPrimaryContainer,
        ),
        backgroundColor: context.colorScheme.onPrimaryContainer,
        body: const _CategoryDetailBuilder(),
      ),
    );
  }
}
