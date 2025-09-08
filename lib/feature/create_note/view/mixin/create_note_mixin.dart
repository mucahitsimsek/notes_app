part of '../create_note_view.dart';

mixin _CreateNoteMixin on BaseState<CreateNoteView> {
  late final CreateNoteViewModel _viewModel;
  late final TextEditingController contentController;
  late final TextEditingController titleController;

  @override
  void initState() {
    _viewModel = CreateNoteViewModel();
    final note = widget.note;
    contentController = TextEditingController(text: note?.content);
    titleController = TextEditingController(text: note?.title);
    _viewModel.onChangeCategory(widget.category?.categoryCode);
    super.initState();
  }

  CategoryEnum? get _category => _viewModel.state.selectedCategory;
  String? get _contentText => contentController.text;
  String? get _titleText => titleController.text;

  Future<void> onSavePressed() async {
    if (_category == null) {
      BaseHelper.showSnackBar('Lütfen kategori seçin');
      return;
    }
    if (_titleText == null || (_titleText?.isEmpty ?? true)) {
      BaseHelper.showSnackBar('Lütfen başlık giriniz');
      return;
    }
    if (_contentText == null || (_contentText?.isEmpty ?? true)) {
      BaseHelper.showSnackBar('Lütfen içerik giriniz');
      return;
    }

    await _viewModel.onSave(
      _titleText!,
      _contentText!,
      isCreate: widget.note == null,
      noteId: widget.note?.id,
      localNote: widget.note,
    );
    pop();
  }

  Future<void> onDeletePressed() async {
    if (widget.note?.categoryId == null) return;
    await _viewModel.deleteNote(widget.note!.id!);
    pop();
  }
}
