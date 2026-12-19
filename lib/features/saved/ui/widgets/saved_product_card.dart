import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/saved_product_entity.dart';

class SavedProductCard extends StatelessWidget {
  final SavedProductEntity product;
  final VoidCallback onRemove;
  final VoidCallback onToggleBag;
  final VoidCallback? onTap;

  const SavedProductCard({
    super.key,
    required this.product,
    required this.onRemove,
    required this.onToggleBag,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          children: [
            // Image Section
            ClipRRect(
              borderRadius: BorderRadius.horizontal(left: Radius.circular(16.r)),
              child: Stack(
                children: [
                  Image.network(
                    product.imageCover,
                    width: 110.w,
                    height: 120.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 110.w,
                      height: 120.h,
                      color: colors.surfaceContainerHighest,
                      child: Icon(Icons.broken_image, color: colors.outline),
                    ),
                  ),
                  if (product.hasDiscount)
                    Positioned(
                      top: 8.h,
                      left: 8.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: colors.error,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          '-${product.discountPercentage.round()}%',
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.onError,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            // Details Section
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.categoryName.toUpperCase(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                product.title,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.favorite_rounded,
                            color: colors.primary,
                            size: 22.r,
                          ),
                          onPressed: onRemove,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          tooltip: 'Remove from Saved',
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        Icon(Icons.star_rounded, color: Colors.amber, size: 16.r),
                        SizedBox(width: 4.w),
                        Text(
                          '${product.ratingsAverage} (${product.ratingsQuantity})',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'EGP ${product.finalPrice.toStringAsFixed(2)}',
                              style: textTheme.titleSmall?.copyWith(
                                color: colors.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (product.hasDiscount)
                              Text(
                                'EGP ${product.price.toStringAsFixed(2)}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.outline,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                          ],
                        ),
                        OutlinedButton.icon(
                          onPressed: onToggleBag,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            side: BorderSide(
                              color: product.inBag ? colors.primary : colors.outline,
                            ),
                            backgroundColor: product.inBag
                                ? colors.primary.withValues(alpha: 0.1)
                                : Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                          icon: Icon(
                            product.inBag
                                ? Icons.shopping_bag_rounded
                                : Icons.shopping_bag_outlined,
                            size: 16.r,
                            color: product.inBag ? colors.primary : colors.onSurface,
                          ),
                          label: Text(
                            product.inBag ? 'In Bag' : 'Add to Bag',
                            style: textTheme.labelSmall?.copyWith(
                              color: product.inBag ? colors.primary : colors.onSurface,
                              fontWeight: product.inBag
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
    );
  }
}
