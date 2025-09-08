import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/product/utils/extensions/context_extensions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.backgroundColor,
    this.actions,
  });

  final String? title;
  final Color? backgroundColor;
  final List<Widget>? actions;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: backgroundColor,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          color: context.colorScheme.primary,
          size: 18.w,
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      actions: actions,
      title: title != null
          ? Text(
              title!,
              style: context.textTheme.titleLarge?.copyWith(
                color: context.colorScheme.primary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
