import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BagButton extends StatelessWidget {
  const BagButton({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;

    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, AppRoutes.cartRoute),
      style: ElevatedButton.styleFrom(
        minimumSize: Size(45.w, 45.h),
        backgroundColor: colors.onSecondary,
        padding: EdgeInsets.zero,
      ),
      child: Icon(Icons.shopping_bag_outlined, color: colors.surface, size: 22),
    );
  }
}
