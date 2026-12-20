import 'package:e_commerce_app/features/product_details/domain/entities/product_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDescriptionCard extends StatefulWidget {
  final ProductDetailsEntity product;

  const ProductDescriptionCard({super.key, required this.product});

  @override
  State<ProductDescriptionCard> createState() => _ProductDescriptionCardState();
}

class _ProductDescriptionCardState extends State<ProductDescriptionCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final subcategories = widget.product.subcategories.join('  ·  ');
    final descriptionStyle = textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
      fontSize: 14.sp,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: widget.product.description,
            style: descriptionStyle,
          ),
          textDirection: Directionality.of(context),
          maxLines: 4,
        )..layout(maxWidth: constraints.maxWidth - 32.w);

        final showViewAll = textPainter.didExceedMaxLines;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Product Description', style: textTheme.labelLarge),
              SizedBox(height: 10.h),

              if (subcategories.isNotEmpty) ...[
                Text(
                  subcategories,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 10.h),
              ],

              Text(
                widget.product.description,
                maxLines: isExpanded ? null : 4,
                overflow: isExpanded
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
                style: descriptionStyle,
              ),

              if (showViewAll) ...[
                SizedBox(height: 8.h),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  },
                  child: Text(
                    isExpanded ? 'View Less' : 'View All',
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
