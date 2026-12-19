import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductImageGallery extends StatefulWidget {
  final String imageCover;
  final List<String> images;

  const ProductImageGallery({
    super.key,
    required this.imageCover,
    required this.images,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  int _selectedIndex = 0;

  List<String> get _images => [
    widget.imageCover,
    ...widget.images.where(
      (image) => image.isNotEmpty && image != widget.imageCover,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final images = _images;
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 320.h,
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Image.network(
            images[_selectedIndex],
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Icon(
              Icons.shopping_bag_outlined,
              size: 100.sp,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        SizedBox(height: 12.h),

        SizedBox(
          height: 70.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemBuilder: (context, index) {
              final isSelected = _selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() => _selectedIndex = index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 80.w,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isSelected
                          ? colors.primary
                          : colors.outlineVariant,
                      width: isSelected ? 2.w : 1.w,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Image.network(
                      images[index],
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.image_not_supported_outlined,
                        size: 24.sp,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemCount: images.length,
          ),
        ),
      ],
    );
  }
}
