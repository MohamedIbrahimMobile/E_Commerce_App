import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackBtn extends StatelessWidget {
  const BackBtn({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(left: 20.w, top: 10.h, bottom: 8.h),
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.surfaceContainerLow,
          padding: EdgeInsets.only(left: 8.w),
          side: BorderSide(width: 1, color: colors.outlineVariant),
        ),
        child: Icon(Icons.arrow_back_ios, color: colors.onSurface, size: 15.sp),
      ),
    );
  }
}
