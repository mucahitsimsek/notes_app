part of '../home_view.dart';

mixin _HomeViewMixin on BaseState<HomeView> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    _viewModel = HomeViewModel();
    super.initState();
  }

  int _totalNoteCount(List<LocaleCategoryModel>? categories) {
    final categories = _viewModel.state.categories;
    if (categories == null) return 0;
    var totalCount = 0;
    for (final category in categories) {
      totalCount = (category.noteCount ?? 0) + totalCount;
    }
    return totalCount;
  }

  Future<void> onCreateNotePressed() async {
    await push(CreateNoteRoute());
    await _viewModel.getCategories();
  }

  void onAvatarPressed() {
    flow(() async {
      await _viewModel.logOut();
    });
    replaceAll([const OnboardingRoute()]);
  }

  Future<void> onCategoryPressed(LocaleCategoryModel? category) async {
    if (category == null) return;
    push(CategoryDetailRoute(category: category));
    await _viewModel.getCategories();
  }
}
