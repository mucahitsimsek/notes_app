part of '../home_view.dart';

final class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    this.category,
  });

  final LocaleCategoryModel? category;
  String? get _categoryIcon => category?.categoryCode?.icon;
  String get _title => category?.categoryCode?.title ?? '';
  int get _noteCount => category?.noteCount ?? 0;

  @override
  Widget build(BuildContext context) {
    if (category == null || _categoryIcon == null) {
      return const SizedBox.shrink();
    }
    return BlocBuilder<HomeViewModel, HomeState>(
      builder: (context, state) {
        return Stack(
          children: [
            SizedBox(
              width: 172.w,
              height: 172.w,
              child: AssetConstants.categorySvg.toSvg(),
            ),
            Positioned(
              top: 24.h,
              left: 24.w,
              child: _categoryIcon!.toSvg(),
            ),
            Positioned(
              bottom: 24.h,
              left: 24.w,
              right: 24.w,
              top: 90.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(6.h),
                  Text(
                    '$_noteCount ${LocaleKeys.home_files.tr()}',
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.primary.withValues(
                        alpha: .3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
