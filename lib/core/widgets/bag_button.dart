import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BagButton extends StatelessWidget {
  const BagButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final itemCount = context.watch<CartCubit>().itemCount;

        return Stack(
          alignment: Alignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.cartRoute),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(50.w, 50.h),
                backgroundColor: colors.onSecondary,
                padding: EdgeInsets.zero,
              ),
              child: Icon(Icons.shopping_bag_outlined, color: colors.surface, size: 22.r),
            ),
            if (itemCount > 0)
              Positioned(
                top: 4.h,
                right: 4.w,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: 18.w,
                    minHeight: 18.h,
                  ),
                  child: Text(
                    '$itemCount',
                    style: TextStyle(
                      color: colors.onPrimary,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
