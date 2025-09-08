part of '../home_view_model.dart';

class HomeState extends Equatable {
  const HomeState({
    this.isLoading = false,
    this.categories,
    this.notes,
    this.user,
  });

  final bool isLoading;
  final List<NoteResponseModel>? notes;
  final List<LocaleCategoryModel>? categories;
  final UserMeResponseModel? user;

  HomeState copyWith({
    bool? isLoading,
    List<NoteResponseModel>? notes,
    List<LocaleCategoryModel>? categories,
    UserMeResponseModel? user,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      categories: categories ?? this.categories,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    notes,
    categories,
    user,
  ];
}
