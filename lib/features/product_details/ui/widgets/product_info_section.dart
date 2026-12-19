import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/features/product_details/domain/entities/product_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductDetailsEntity product;

  const ProductInfoSection({super.key, required this.product});

  String _formatPrice(double price) {
    return price
        .toStringAsFixed(0)
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${product.brandName} / ${product.categoryName}',
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: AppColors.starColor, size: 15.sp),
                  SizedBox(width: 4.w),
                  Text(
                    product.ratingsAverage.toStringAsFixed(1),
                    style: textTheme.labelSmall,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '(${product.ratingsQuantity} Reviews)',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),

        Text(
          product.title,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),
        SizedBox(height: 12.h),

        Row(
          children: [
            Text(
              'EGP ${_formatPrice(product.finalPrice)}',
              style: AppStyles.monoLarge.copyWith(color: colors.primary),
            ),
            if (product.hasDiscount) ...[
              SizedBox(width: 15.w),
              Text(
                'EGP ${_formatPrice(product.price)}',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              SizedBox(width: 10.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: colors.primary.withAlpha(30),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                  style: TextStyle(
                    color: AppColors.cobalt,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
