import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_state.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

String _egp(double price) {
  final priceToString = price.toStringAsFixed(0);
  final buffer = StringBuffer();

  for (var i = 0; i < priceToString.length; i++) {
    if (i > 0 && (priceToString.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(priceToString[i]);
  }

  return buffer.toString();
}

class PrimeProductCard extends StatelessWidget {
  final HomeProductEntity product;

  const PrimeProductCard({super.key, required this.product});

  void _confirmRemoveItemFromSaved(BuildContext context) {
    DialogUtils.showMessage(
      context: context,
      title: 'Remove Saved Item',
      message: 'Are you sure you want to remove the item from your saved list?',
      posActionName: 'Remove',
      isDestructive: true,
      posAction: () {
        context.read<SavedCubit>().removeFromWishlist(product.id);
      },
      negActionName: 'Cancel',
    );
  }

  void _confirmRemoveItemFromCart(BuildContext context) {
    DialogUtils.showMessage(
      context: context,
      title: 'Remove Item',
      message: 'Are you sure you want to remove the product from your bag?',
      posActionName: 'Remove',
      isDestructive: true,
      posAction: () {
        context.read<CartCubit>().removeFromCart(product.id);
      },
      negActionName: 'Cancel',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cartCubit = context.read<CartCubit>();
        final inCart = cartCubit.isInCart(product.id);

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.productDetailsRoute,
              arguments: product.id,
            );
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: inCart
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 150 / 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          product.imageCover,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.image_not_supported_outlined,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (product.hasDiscount)
                          Positioned(
                            left: 8.w,
                            top: 8.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 7.w,
                                vertical: 3.h,
                              ),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Text(
                                '-${product.discountPercentage.toStringAsFixed(0)}%',
                                style: textTheme.titleLarge?.copyWith(
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          right: 5.w,
                          top: 5.h,
                          child: BlocBuilder<SavedCubit, SavedState>(
                            builder: (context, state) {
                              final savedCubit = context.read<SavedCubit>();
                              final isSaved = savedCubit.isSaved(product.id);

                              return GestureDetector(
                                onTap: () {
                                  if (isSaved) {
                                    _confirmRemoveItemFromSaved(context);
                                  } else {
                                    savedCubit.addToWishlist(product.id);
                                  }
                                },
                                child: Container(
                                  width: 35.w,
                                  height: 35.h,
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceContainerLowest,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isSaved
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border,
                                    size: 22.sp,
                                    color: isSaved
                                        ? AppColors.error
                                        : colorScheme.onSurface,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (inCart)
                          Positioned(
                            left: 8.w,
                            bottom: 8.h,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 3.h,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Row(
                                spacing: 5.w,
                                children: [
                                  Icon(
                                    Icons.shopping_bag_outlined,
                                    color: colorScheme.onPrimary,
                                    size: 15.sp,
                                  ),
                                  Text(
                                    'IN BAG',
                                    style: textTheme.titleLarge?.copyWith(
                                      color: colorScheme.onPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10.w),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.brandName.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleLarge,
                      ),
                    ),
                    Icon(Icons.star, size: 15.sp, color: AppColors.starColor),
                    SizedBox(width: 3.w),
                    Text(
                      product.ratingsAverage.toStringAsFixed(1),
                      style: textTheme.titleLarge,
                    ),
                  ],
                ),
                SizedBox(height: 6.w),
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge,
                ),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.hasDiscount)
                          Text(
                            _egp(product.price),
                            style: textTheme.titleLarge?.copyWith(
                              decoration: TextDecoration.lineThrough,
                              decorationColor: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        if (product.hasDiscount) SizedBox(height: 5.w),
                        Text(
                          'EGP ${_egp(product.finalPrice)}',
                          style: AppStyles.price,
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (inCart) {
                          _confirmRemoveItemFromCart(context);
                        } else {
                          cartCubit.addToCart(product.id);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size(40.w, 40.h),
                        backgroundColor: inCart
                            ? AppColors.cobalt
                            : colorScheme.onSecondary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Icon(
                        inCart ? Icons.check : Icons.add,
                        color: inCart ? AppColors.white : colorScheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
