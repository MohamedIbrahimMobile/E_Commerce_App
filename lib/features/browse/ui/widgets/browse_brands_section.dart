import 'package:e_commerce_app/features/browse/domain/entities/brand_entity.dart';
import 'package:e_commerce_app/features/browse/ui/widgets/brand_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrowseBrandsSection extends StatelessWidget {
  const BrowseBrandsSection({
    super.key,
    required this.brandsList,
    required this.onBrandTap,
  });

  final List<BrandEntity> brandsList;
  final ValueChanged<BrandEntity> onBrandTap;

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
              Text('Brands', style: textTheme.displayLarge),
              Text('${brandsList.length} BRANDS', style: textTheme.titleLarge),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 100.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            scrollDirection: Axis.horizontal,
            itemCount: brandsList.length,
            separatorBuilder: (_, _) => SizedBox(width: 10.w),
            itemBuilder: (context, index) {
              final brand = brandsList[index];

              return SizedBox(
                width: 160.w,
                child: BrandCard(brand: brand, onTap: () => onBrandTap(brand)),
              );
            },
          ),
        ),
      ],
    );
  }
}
