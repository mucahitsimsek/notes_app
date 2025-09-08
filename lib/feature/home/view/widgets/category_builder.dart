part of '../home_view.dart';

final class _CategoryBuilder extends StatelessWidget {
  const _CategoryBuilder();

  @override
  Widget build(BuildContext context) {
    final viewState = context.findAncestorStateOfType<_HomeViewState>();
    return BlocBuilder<HomeViewModel, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const AppPadding.symmetricHorizontalRegular(),
          child: Wrap(
            spacing: 16.w,
            runSpacing: 28.h,
            children: List.generate(
              state.categories?.length ?? 0,
              (index) {
                final category = state.categories?[index];
                return GestureDetector(
                  onTap: () => viewState?.onCategoryPressed(category),
                  child: _CategoryCard(category: category),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
