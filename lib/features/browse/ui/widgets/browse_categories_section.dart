import 'package:e_commerce_app/features/browse/domain/entities/category_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'browse_category_card.dart';

class BrowseCategoriesSection extends StatelessWidget {
  const BrowseCategoriesSection({
    super.key,
    required this.categoriesList,
    required this.onCategoryTap,
  });

  final List<CategoryEntity> categoriesList;
  final ValueChanged<CategoryEntity> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Categories', style: textTheme.displayLarge),
              Text(
                '${categoriesList.length} CATEGORIES',
                style: textTheme.titleLarge,
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        GridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categoriesList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            mainAxisExtent: 130.h,
          ),
          itemBuilder: (context, index) {
            final category = categoriesList[index];

            return BrowseCategoryCard(
              category: category,
              onTap: () => onCategoryTap(category),
            );
          },
        ),
      ],
    );
  }
}
