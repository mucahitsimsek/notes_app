part of '../category_detail_view.dart';

final class _CategoryDetailBuilder extends StatelessWidget {
  const _CategoryDetailBuilder();

  @override
  Widget build(BuildContext context) {
    final viewState = context
        .findAncestorStateOfType<_CategoryDetailViewState>();
    return BlocBuilder<CategoryDetailViewModel, CategoryDetailState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: SizedBox(
              width: 24.w,
              height: 24.w,
              child: const CircularProgressIndicator.adaptive(
                strokeWidth: 4,
              ),
            ),
          );
        }

        final notes = state.notes ?? [];

        if (notes.isEmpty) {
          return Center(
            child: Text(
              'Henüz not bulunmuyor',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurface.withValues(
                  alpha: .7,
                ),
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16).r,
          child: MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return GestureDetector(
                onTap: () => viewState?.onNotePressed(note),
                child: Container(
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSurfaceVariant,
                    borderRadius: BorderRadius.circular(16).r,
                  ),
                  padding: const EdgeInsets.all(12).r,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.title ?? 'Başlıksız',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        note.content ?? '',
                        maxLines: 10,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurface.withValues(
                            alpha: .8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
