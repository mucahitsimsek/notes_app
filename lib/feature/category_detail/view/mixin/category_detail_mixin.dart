part of '../category_detail_view.dart';

mixin _CategoryDetailMixin on BaseState<CategoryDetailView> {
  late final CategoryDetailViewModel _viewModel;

  @override
  void initState() {
    _viewModel = CategoryDetailViewModel(category: widget.category);
    super.initState();
  }

  Future<void> onNotePressed(NoteLocaleModel? note) async {
    if (note == null) return;
    await push(
      CreateNoteRoute(
        note: note,
        category: widget.category,
      ),
    );
    await _viewModel.getNotes(enableLoading: false);
  }

  Future<void> onCreateNotePressed() async {
    await push(CreateNoteRoute(category: widget.category));
    await _viewModel.getNotes(enableLoading: false);
  }
}
