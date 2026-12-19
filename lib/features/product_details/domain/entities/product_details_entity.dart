import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

import 'product_review_entity.dart';

class ProductDetailsEntity extends HomeProductEntity {
  final List<String> images;
  final int quantity;
  final List<String> subcategories;
  final List<ProductReviewEntity> reviews;

  const ProductDetailsEntity({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    super.priceAfterDiscount,
    required super.imageCover,
    required super.sold,
    required super.ratingsAverage,
    required super.ratingsQuantity,
    required super.categoryName,
    required super.brandName,
    super.createdAt,
    required this.images,
    required this.quantity,
    required this.subcategories,
    required this.reviews,
  });
}
