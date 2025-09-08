import 'package:injectable/injectable.dart';
import 'package:notes_app/product/data/manager/notebook_locale_client_manager.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/data/models/locale/notebook_locale_data_model.dart';
import 'package:notes_app/product/data/repositories/locale/interfaces/notebook_repository.dart';
import 'package:notes_app/product/utils/constants/locale_key_constants.dart';

@Injectable(as: NotebookRepository)
final class NotebookRepositoryImpl implements NotebookRepository {
  NotebookRepositoryImpl(this._hiveClient);
  final NotebookLocaleClientManager _hiveClient;
  final String _key = LocaleKeyConstants.notebookKey;

  @override
  Future<void> init() {
    return _hiveClient.init();
  }

  @override
  NotebookLocaleDataModel getNotebook() {
    final data = _hiveClient.read(_key);
    if (data == null) {
      return const NotebookLocaleDataModel();
    }
    return NotebookLocaleDataModel.fromJson(data.cast());
  }

  @override
  Future<void> writeNotebook(NotebookLocaleDataModel notebook) async {
    await _hiveClient.write(_key, notebook.toJson());
  }

  @override
  LocaleCategoryModel? getCategory(String categoryId) {
    final notebook = getNotebook();
    try {
      return notebook.categories.firstWhere(
        (c) => c.categoryId == categoryId,
      );
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  List<LocaleCategoryModel> getCategories() {
    final notebook = getNotebook();
    return notebook.categories;
  }

  @override
  NoteLocaleModel? getNote(String noteId) {
    final notebook = getNotebook();
    try {
      return notebook.notes.firstWhere((n) => n.id == noteId);
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  List<NoteLocaleModel> getNotes({String? categoryId}) {
    final notebook = getNotebook();
    if (categoryId != null) {
      return notebook.notes.where((n) => n.categoryId == categoryId).toList();
    }
    return notebook.notes;
  }

  @override
  Future<void> addNote(NoteLocaleModel note) async {
    final notebook = getNotebook();
    final updatedNotes = [...notebook.notes, note];

    final updatedCategories = notebook.categories.map((c) {
      if (c.categoryId == note.categoryId) {
        return c.copyWith(noteCount: (c.noteCount ?? 0) + 1);
      }
      return c;
    }).toList();

    final updatedNotebook = NotebookLocaleDataModel(
      notes: updatedNotes,
      categories: updatedCategories,
    );
    await writeNotebook(updatedNotebook);
  }

  @override
  Future<void> updateNote(NoteLocaleModel updatedNote) async {
    final notebook = getNotebook();
    final oldNoteIndex = notebook.notes.indexWhere(
      (n) => n.id == updatedNote.id,
    );

    if (oldNoteIndex == -1) return;

    final updatedNotes = notebook.notes.map((n) {
      return n.id == updatedNote.id ? updatedNote : n;
    }).toList();

    final updatedCategories = notebook.categories.map((c) {
      var count = c.noteCount ?? 0;

      final oldNote = notebook.notes[oldNoteIndex];
      if (c.categoryId == oldNote.categoryId &&
          oldNote.categoryId != updatedNote.categoryId) {
        count = (count - 1).clamp(0, double.infinity).toInt();
      }
      if (c.categoryId == updatedNote.categoryId &&
          oldNote.categoryId != updatedNote.categoryId) {
        count += 1;
      }

      return c.copyWith(noteCount: count);
    }).toList();

    final updatedNotebook = NotebookLocaleDataModel(
      notes: updatedNotes,
      categories: updatedCategories,
    );

    await writeNotebook(updatedNotebook);
  }

  @override
  Future<void> addCategory(LocaleCategoryModel category) async {
    final notebook = getNotebook();
    final updatedCategories = [...notebook.categories, category];
    final updatedNotebook = NotebookLocaleDataModel(
      notes: notebook.notes,
      categories: updatedCategories,
    );
    await writeNotebook(updatedNotebook);
  }

  @override
  Future<void> updateCategory(LocaleCategoryModel updatedCategory) async {
    final notebook = getNotebook();
    final updatedCategories = notebook.categories.map((c) {
      return c.categoryId == updatedCategory.categoryId ? updatedCategory : c;
    }).toList();
    final updatedNotebook = NotebookLocaleDataModel(
      notes: notebook.notes,
      categories: updatedCategories,
    );
    await writeNotebook(updatedNotebook);
  }
}
