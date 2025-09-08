import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/data/models/locale/notebook_locale_data_model.dart';

abstract interface class NotebookRepository {
  Future<void> init();
  NotebookLocaleDataModel getNotebook();
  Future<void> writeNotebook(NotebookLocaleDataModel notebook);
  List<LocaleCategoryModel>? getCategories();
  LocaleCategoryModel? getCategory(String categoryId);
  List<NoteLocaleModel> getNotes({String? categoryId});
  NoteLocaleModel? getNote(String noteId);
  Future<void> updateCategory(LocaleCategoryModel updatedCategory);
  Future<void> updateNote(NoteLocaleModel updatedNote);
  Future<void> addCategory(LocaleCategoryModel category);
  Future<void> addNote(NoteLocaleModel note);
}
