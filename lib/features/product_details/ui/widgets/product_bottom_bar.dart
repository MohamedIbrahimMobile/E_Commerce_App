import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/features/product_details/domain/entities/product_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductBottomBar extends StatelessWidget {
  final ProductDetailsEntity product;
  final int quantity;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const ProductBottomBar({
    super.key,
    required this.product,
    required this.quantity,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  String _formatPrice(double price) {
    return price.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalPrice = product.finalPrice * quantity;
    final isInStock = product.quantity > 0;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 12.h,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(
          top: BorderSide(
            color: colors.outlineVariant,
            width: 1.h,
          ),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onFavoriteTap,
            child: Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : colors.onSurface,
                size: 22.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),

          Expanded(
            child: SizedBox(
              height: 50.h,
              child: ElevatedButton(
                onPressed: isInStock ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.cobalt,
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
                      color: AppColors.white,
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
                      style: AppStyles.price.copyWith(
                        color: colors.onPrimary,
                      ),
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