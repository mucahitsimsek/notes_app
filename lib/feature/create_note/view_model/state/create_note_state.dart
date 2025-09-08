part of '../create_note_view_model.dart';

final class CreateNoteState extends Equatable {
  const CreateNoteState({
    this.isLoading = false,
    this.selectedCategory,
  });

  final bool isLoading;
  final CategoryEnum? selectedCategory;

  CreateNoteState copyWith({
    bool? isLoading,
    CategoryEnum? selectedCategory,
  }) {
    return CreateNoteState(
      isLoading: isLoading ?? this.isLoading,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [isLoading, selectedCategory];
}
