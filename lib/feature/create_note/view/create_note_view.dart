import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:notes_app/feature/create_note/view_model/create_note_view_model.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/state/base/base_state.dart';
import 'package:notes_app/product/utils/constants/enums/category_enum.dart';
import 'package:notes_app/product/utils/extensions/asset_extensions.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';
import 'package:notes_app/product/utils/extensions/media_query_extension.dart';
import 'package:notes_app/product/utils/helpers/base_helper.dart';
import 'package:notes_app/product/widgets/app_bar/custom_app_bar.dart';
import 'package:notes_app/product/widgets/button/async_button.dart';
import 'package:notes_app/product/widgets/padding/app_padding.dart';

part 'mixin/create_note_mixin.dart';
part 'widgets/form_widget.dart';

@RoutePage()
final class CreateNoteView extends StatefulWidget {
  const CreateNoteView({
    super.key,
    this.note,
    this.category,
  });

  final NoteLocaleModel? note;
  final LocaleCategoryModel? category;

  @override
  State<CreateNoteView> createState() => _CreateNoteViewState();
}

class _CreateNoteViewState extends BaseState<CreateNoteView>
    with _CreateNoteMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _viewModel,
      child: Scaffold(
        backgroundColor: context.colorScheme.onPrimaryContainer,
        appBar: CustomAppBar(
          backgroundColor: context.colorScheme.onPrimaryContainer,
          title: widget.note != null ? 'Düzenle' : 'Not Oluştur',
          actions: widget.note != null
              ? [
                  GestureDetector(
                    onTap: onDeletePressed,
                    child: Icon(
                      Icons.delete_forever_outlined,
                      size: 24.w,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  Gap(16.w),
                ]
              : null,
        ),
        body: Stack(
          children: [
            const Column(
              children: [
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _FormWidget(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: context.mediaQueryPadding.bottom + 16.h,
                  left: 20.w,
                  right: 20.w,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BlocBuilder<CreateNoteViewModel, CreateNoteState>(
                      builder: (context, state) {
                        return DropdownButtonFormField<CategoryEnum>(
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: context.colorScheme.onSurface,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            floatingLabelStyle: TextStyle(
                              color: context.colorScheme.primary,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                            filled: true,
                            fillColor: context.colorScheme.onSurfaceVariant,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8).r,
                              borderSide: BorderSide.none,
                            ),
                            errorMaxLines: 3,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 16,
                            ).r,
                          ),
                          hint: Text(
                            'Kategori Seç',
                            style: context.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.onSurface.withValues(
                                alpha: .7,
                              ),
                            ),
                          ),
                          initialValue: state.selectedCategory,
                          dropdownColor: context.colorScheme.onSurfaceVariant,
                          menuMaxHeight: 250.h,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontSize: 14.sp,
                            color: context.colorScheme.onSurface,
                          ),
                          items: CategoryEnum.values.map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Row(
                                children: [
                                  category.icon.toSvg(size: 20.w),
                                  SizedBox(width: 8.w),
                                  Text(
                                    category.title,
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: _viewModel.onChangeCategory,
                        );
                      },
                    ),
                    SizedBox(height: 12.h),
                    AsyncButton(
                      width: double.infinity,
                      onPressed: onSavePressed,
                      child: Text(
                        'Kaydet',
                        style: context.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
