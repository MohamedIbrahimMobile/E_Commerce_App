import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/features/browse/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrowseCategoryCard extends StatelessWidget {
  const BrowseCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  final CategoryEntity category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              category.image,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return Container(
                  color: colors.surfaceContainerLow,
                  child: Icon(
                    Icons.category_outlined,
                    size: 40.w,
                    color: colors.onSurfaceVariant,
                  ),
                );
              },
            ),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 16.w,
              right: 16.w,
              bottom: 14.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collection',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.border,
                    ),
                  ),
                  Text(
                    category.name,
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
