part of '../category_detail_view_model.dart';

final class CategoryDetailState extends Equatable {
  const CategoryDetailState({
    this.isLoading = false,
    this.notes,
    this.category,
  });

  final bool isLoading;
  final List<NoteLocaleModel>? notes;
  final LocaleCategoryModel? category;

  CategoryDetailState copyWith({
    bool? isLoading,
    List<NoteLocaleModel>? notes,
    LocaleCategoryModel? category,
  }) {
    return CategoryDetailState(
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    notes,
    category,
  ];
}
