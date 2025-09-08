import 'package:equatable/equatable.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/notebook_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';
import 'package:notes_app/product/utils/mapper/converter.dart';
import 'package:notes_app/product/utils/mixins/flow_mixin.dart';

part 'state/category_detail_state.dart';

final class CategoryDetailViewModel extends BaseCubit<CategoryDetailState>
    with FlowMixin {
  CategoryDetailViewModel({LocaleCategoryModel? category})
    : super(CategoryDetailState(category: category)) {
    _notebookRemoteRepository = getIt.call();
    _notebookRepository = getIt.call();
    getNotes();
  }

  late final NotebookRemoteRepository _notebookRemoteRepository;
  late final NotebookRepository _notebookRepository;

  Future<void> getNotes({bool enableLoading = true}) async {
    emit(state.copyWith(isLoading: enableLoading));
    final categoryId = state.category?.categoryId;
    final localeNotes = _notebookRepository.getNotes(
      categoryId: categoryId,
    );
    emit(state.copyWith(notes: localeNotes));
    if (localeNotes.isEmpty) {
      await flow(() async {
        final remoteNotes = await _notebookRemoteRepository.getNotes(
          categoryId: categoryId,
        );
        final notebook = _notebookRepository.getNotebook();
        final parsedNotes = remoteNotes?.toLocale();
        await _notebookRepository.writeNotebook(
          notebook.copyWith(
            notes: [
              ...notebook.notes,
              ...parsedNotes ?? [],
            ],
          ),
        );
        emit(state.copyWith(notes: parsedNotes));
      });
    }
    emit(state.copyWith(isLoading: false));
  }
}
