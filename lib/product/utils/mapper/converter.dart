import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/category_response_model.dart';
import 'package:notes_app/product/data/models/remote/response/notebook/note_response_model.dart';

extension CategoryResponseMapper on CategoryResponseModel {
  LocaleCategoryModel toLocale() {
    return LocaleCategoryModel(
      categoryId: categoryId,
      title: title,
      categoryCode: categoryCode,
      createdAt: createdAt,
      noteCount: noteCount,
    );
  }
}

extension NoteResponseMapper on NoteResponseModel {
  NoteLocaleModel toLocale() {
    return NoteLocaleModel(
      id: id,
      title: title,
      content: content,
      categoryId: categoryId,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension ListNoteResponseMapper on List<NoteResponseModel> {
  List<NoteLocaleModel> toLocale() {
    return map((e) => e.toLocale()).toList();
  }
}

extension ListCategoryResponseMapper on List<CategoryResponseModel> {
  List<LocaleCategoryModel> toLocale() {
    return map((e) => e.toLocale()).toList();
  }
}
