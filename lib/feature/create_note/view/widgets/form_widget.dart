part of '../create_note_view.dart';

final class _FormWidget extends StatelessWidget {
  const _FormWidget();

  @override
  Widget build(BuildContext context) {
    final viewState = context.findAncestorStateOfType<_CreateNoteViewState>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: viewState?.titleController,
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            hintText: 'Başlık',
            hintStyle: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onSurface.withValues(alpha: .5),
            ),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            fillColor: context.colorScheme.onPrimaryContainer,
            enabledBorder: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 8.h,
            ),
          ),
          contextMenuBuilder: (context, editableTextState) {
            return AdaptiveTextSelectionToolbar.editableText(
              editableTextState: editableTextState,
            );
          },
        ),
        Padding(
          padding: const AppPadding.symmetricHorizontalRegular(),
          child: Divider(
            color: context.colorScheme.primary,
            height: 1,
            thickness: 0.1,
          ),
        ),
        Expanded(
          child: TextFormField(
            controller: viewState?.contentController,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            autofocus: true,
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onSurface,
            ),
            decoration: InputDecoration(
              hintText: 'Notunuz...',
              hintStyle: context.textTheme.titleLarge?.copyWith(
                color: context.colorScheme.onSurface.withValues(alpha: .5),
              ),
              border: InputBorder.none,
              fillColor: context.colorScheme.onPrimaryContainer,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 24.w,
                vertical: 16.h,
              ),
            ),
            contextMenuBuilder: (context, editableTextState) {
              return AdaptiveTextSelectionToolbar.editableText(
                editableTextState: editableTextState,
              );
            },
          ),
        ),
      ],
    );
  }
}
