import 'package:e_commerce_app/features/browse/domain/entities/brand_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.onTap, required this.brand});

  final VoidCallback? onTap;
  final BrandEntity brand;

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = Theme.of(context).colorScheme;
    TextTheme textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.sp),
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 1, color: colors.primary),
                    shape: BoxShape.circle,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50.r),
                    child: Image.network(
                      brand.image,
                      width: 40.w,
                      height: 40.h,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.storefront_outlined,
                        size: 30.w,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                Icon(
                  Icons.north_east_rounded,
                  color: colors.onSurfaceVariant.withAlpha(100),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 4.w),
              child: Text(
                brand.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
