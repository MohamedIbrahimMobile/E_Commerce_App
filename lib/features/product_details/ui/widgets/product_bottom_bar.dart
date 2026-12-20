import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/product_details/domain/entities/product_details_entity.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductBottomBar extends StatelessWidget {
  final ProductDetailsEntity product;
  final int quantity;

  const ProductBottomBar({
    super.key,
    required this.product,
    required this.quantity,
  });

  String _formatPrice(double price) {
    return price
        .toStringAsFixed(0)
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',');
  }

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

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalPrice = product.finalPrice * quantity;
    final isInStock = product.quantity > 0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: colors.outlineVariant, width: 1.h),
        ),
      ),
      child: Row(
        children: [
          BlocBuilder<SavedCubit, SavedState>(
            builder: (context, state) {
              final savedCubit = context.watch<SavedCubit>();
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
                  width: 50.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Icon(
                    isSaved ? Icons.favorite : Icons.favorite_border,
                    color: isSaved ? Colors.red : colors.onSurface,
                    size: 22.sp,
                  ),
                ),
              );
            },
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: SizedBox(
              height: 50.h,
              child: ElevatedButton(
                onPressed: isInStock
                    ? () {
                        context.read<CartCubit>().addToCart(
                          product.id,
                          quantity: quantity,
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  elevation: 0,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: colors.onPrimary,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Add to Cart',
                      style: textTheme.displayLarge?.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$quantity  ·  EGP ${_formatPrice(totalPrice)}',
                      style: AppStyles.price.copyWith(color: colors.onPrimary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
