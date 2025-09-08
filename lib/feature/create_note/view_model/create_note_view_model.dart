import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:notes_app/inject.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/data/models/locale/notebook_locale_data_model.dart';
import 'package:notes_app/product/data/models/remote/request/notebook/create_note_request_model.dart';
import 'package:notes_app/product/data/models/remote/request/notebook/update_note_request_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart';
import 'package:notes_app/product/data/repositories/remote/interfaces/notebook_repository.dart';
import 'package:notes_app/product/state/base/base_cubit.dart';
import 'package:notes_app/product/utils/constants/enums/category_enum.dart';
import 'package:notes_app/product/utils/mapper/converter.dart';
import 'package:notes_app/product/utils/mixins/flow_mixin.dart';

part 'state/create_note_state.dart';

final class CreateNoteViewModel extends BaseCubit<CreateNoteState>
    with FlowMixin {
  CreateNoteViewModel() : super(const CreateNoteState()) {
    _notebookRepo = getIt.call();
    _notebookLocaleRepo = getIt.call();
  }

  late final NotebookRemoteRepository _notebookRepo;
  late final NotebookRepository _notebookLocaleRepo;

  void onChangeCategory(CategoryEnum? category) {
    emit(state.copyWith(selectedCategory: category));
  }

  Future<void> onSave(
    String title,
    String content, {
    bool isCreate = true,
    String? noteId,
    NoteLocaleModel? localNote,
  }) async {
    final categoryId = await _findCategory();
    if (categoryId == null) return;
    if (isCreate) {
      final localId =
          '${DateTime.now().millisecondsSinceEpoch}${Random().nextInt(1000)}';

      final note = NoteLocaleModel(
        id: localId,
        title: title,
        content: content,
        categoryId: categoryId,
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
      );

      await _notebookLocaleRepo.addNote(note);

      await flow(() async {
        final remoteNote = await _notebookRepo.addNote(
          CreateNoteRequestModel(
            title: title,
            content: content,
            categoryId: categoryId,
          ),
        );

        final updatedNote = note.copyWith(id: remoteNote.id);
        await _notebookLocaleRepo.updateNote(updatedNote);
      });
    }

    if (!isCreate && noteId != null) {
      final existingNote = _notebookLocaleRepo.getNote(noteId);

      if (existingNote == null) {
        await flow(() async {
          final remoteNote = await _notebookRepo.addNote(
            CreateNoteRequestModel(
              title: title,
              content: content,
              categoryId: categoryId,
            ),
          );

          await _notebookLocaleRepo.updateNote(
            localNote!.copyWith(
              id: remoteNote.id,
              title: title,
              content: content,
            ),
          );
        });
      } else {
        await flow(() async {
          await _notebookRepo.updateNote(
            UpdateNoteRequestModel(
              title: title,
              content: content,
              categoryId: categoryId,
            ),
            noteId,
          );
        });
        await _notebookLocaleRepo.updateNote(
          localNote!.copyWith(title: title, content: content),
        );
      }
    }
  }

  Future<String?> _findCategory() async {
    final localeCategories = _notebookLocaleRepo.getCategories();
    final localeCategory = localeCategories?.firstWhere(
      (e) => e.categoryCode?.code == state.selectedCategory?.code,
    );
    if (localeCategory != null) return localeCategory.categoryId;

    final remoteCategories = await _notebookRepo.getCategories();
    if (remoteCategories == null || remoteCategories.isEmpty) return null;

    final notebook = _notebookLocaleRepo.getNotebook();
    await _notebookLocaleRepo.writeNotebook(
      notebook.copyWith(categories: remoteCategories.toLocale()),
    );

    final category = remoteCategories.firstWhere(
      (e) => e.categoryCode?.code == state.selectedCategory?.code,
    );

    return category.categoryId;
  }

  Future<void> deleteNote(String noteId) async {
    final notebook = _notebookLocaleRepo.getNotebook();

    final noteToDelete = notebook.notes.firstWhere(
      (n) => n.id == noteId,
    );

    if (noteToDelete.categoryId == null) return;

    final updatedNotes = notebook.notes.where((n) => n.id != noteId).toList();

    final updatedCategories = notebook.categories.map((c) {
      if (c.categoryId == noteToDelete.categoryId) {
        return c.copyWith(
          noteCount: ((c.noteCount ?? 1) - 1).clamp(0, double.infinity).toInt(),
        );
      }
      return c;
    }).toList();

    final updatedNotebook = NotebookLocaleDataModel(
      notes: updatedNotes,
      categories: updatedCategories,
    );

    await _notebookLocaleRepo.writeNotebook(updatedNotebook);
  }
}
