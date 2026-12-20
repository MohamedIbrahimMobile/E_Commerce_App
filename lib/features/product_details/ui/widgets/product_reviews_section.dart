import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/features/product_details/domain/entities/product_review_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductReviewsSection extends StatelessWidget {
  final List<ProductReviewEntity> reviews;

  const ProductReviewsSection({super.key, required this.reviews});

  String _formatDate(DateTime? date) {
    if (date == null) return '';

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  void _showAllReviews(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final textTheme = Theme.of(context).textTheme;

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 0.85,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 12.h),
                  Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: colors.outlineVariant,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Customer Reviews',
                            style: textTheme.titleMedium,
                          ),
                        ),
                        Text(
                          '${reviews.length} Reviews',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: colors.outlineVariant),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.all(16.w),
                      itemCount: reviews.length,
                      itemBuilder: (context, index) {
                        return _ReviewCard(
                          review: reviews[index],
                          date: _formatDate(reviews[index].createdAt),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Customer Reviews', style: textTheme.labelLarge),
            if (reviews.length > 3)
              GestureDetector(
                onTap: () => _showAllReviews(context),
                child: Text(
                  'View All',
                  style: textTheme.labelSmall?.copyWith(color: colors.primary),
                ),
              ),
          ],
        ),
        SizedBox(height: 12.h),

        if (reviews.isEmpty)
          Text(
            'No reviews yet.',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),

        ...reviews
            .take(3)
            .map(
              (review) => _ReviewCard(
                review: review,
                date: _formatDate(review.createdAt),
              ),
            ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final ProductReviewEntity review;
  final String date;

  const _ReviewCard({required this.review, required this.date});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                review.userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall?.copyWith(color: colors.onSurface),
              ),
              if (date.isNotEmpty) ...[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Text('·', style: textTheme.bodySmall),
                ),
                Text(
                  date,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 11.sp,
                  ),
                ),
              ],
              const Spacer(),
              Icon(Icons.star, color: AppColors.starColor, size: 14.sp),
              SizedBox(width: 3.w),
              Text(
                review.rating.toStringAsFixed(1),
                style: textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            review.review,
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
