import 'package:e_commerce_app/core/widgets/bag_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.isBagScreen = false,
    this.isBorder = true,
  });

  final String title;
  final bool isBagScreen;
  final bool isBorder;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;

    return AppBar(
      title: Text(title),
      leadingWidth: 70.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 20.w, top: 8.h, bottom: 5.h),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.surfaceContainerLow,
            padding: EdgeInsets.only(left: 8.w),
            side: BorderSide(width: 1, color: colors.outlineVariant),
          ),
          child: Icon(Icons.arrow_back_ios, color: colors.onSurface),
        ),
      ),
      actionsPadding: EdgeInsets.only(right: 16.w),
      actions: [Visibility(visible: !isBagScreen, child: BagButton())],
      bottom: isBorder
          ? PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: colors.outlineVariant),
            )
          : null,
    );
  }
}
