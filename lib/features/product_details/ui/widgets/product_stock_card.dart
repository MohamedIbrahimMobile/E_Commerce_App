import 'package:e_commerce_app/core/widgets/quantity_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductStockCard extends StatelessWidget {
  final int quantity;
  final int selectedQuantity;
  final ValueChanged<int> onQuantityChanged;

  const ProductStockCard({
    super.key,
    required this.quantity,
    required this.selectedQuantity,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isInStock = quantity > 0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 8.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: isInStock ? const Color(0xFF00A86B) : colors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    isInStock ? 'In Stock' : 'Out of Stock',
                    style: textTheme.labelLarge,
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                '$quantity units available',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const Spacer(),

          QuantitySelector(
            quantity: selectedQuantity,
            maxQuantity: quantity,
            onChanged: onQuantityChanged,
          ),
        ],
      ),
    );
  }
}
