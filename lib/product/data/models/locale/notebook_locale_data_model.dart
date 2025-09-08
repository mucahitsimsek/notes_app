import 'package:equatable/equatable.dart';
import 'package:notes_app/product/data/models/locale/category_model.dart';
import 'package:notes_app/product/data/models/locale/note_model.dart';

final class NotebookLocaleDataModel extends Equatable {
  const NotebookLocaleDataModel({
    this.notes = const [],
    this.categories = const [],
  });

  factory NotebookLocaleDataModel.fromJson(Map<String, dynamic> json) {
    return NotebookLocaleDataModel(
      notes:
          (json['notes'] as List<dynamic>?)
              ?.map((e) => NoteLocaleModel.fromJson(e as Map<dynamic, dynamic>))
              .toList() ??
          [],
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map(
                (e) => LocaleCategoryModel.fromJson(e as Map<dynamic, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  final List<NoteLocaleModel> notes;
  final List<LocaleCategoryModel> categories;

  Map<String, dynamic> toJson() {
    return {
      'notes': notes.map((e) => e.toJson()).toList(),
      'categories': categories.map((e) => e.toJson()).toList(),
    };
  }

  NotebookLocaleDataModel copyWith({
    List<NoteLocaleModel>? notes,
    List<LocaleCategoryModel>? categories,
  }) {
    return NotebookLocaleDataModel(
      notes: notes ?? this.notes,
      categories: categories ?? this.categories,
    );
  }

  @override
  List<Object?> get props => [notes, categories];
}
