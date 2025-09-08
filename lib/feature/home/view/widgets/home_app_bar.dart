part of '../home_view.dart';

final class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar();

  @override
  Widget build(BuildContext context) {
    final homeViewState = context.findAncestorStateOfType<_HomeViewState>();
    return BlocBuilder<HomeViewModel, HomeState>(
      builder: (context, state) {
        return Padding(
          padding: const AppPadding.symmetricHorizontalRegular(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${LocaleKeys.welcome}, ${state.user?.username}!',
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(4.h),
                  AssetConstants.noteTakingAppSvg.toSvg(),
                ],
              ),
              GestureDetector(
                onTap: homeViewState?.onAvatarPressed,
                child: CircleAvatar(
                  radius: 18.r,
                  child: Icon(
                    Icons.logout_rounded,
                    size: 18.w,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
