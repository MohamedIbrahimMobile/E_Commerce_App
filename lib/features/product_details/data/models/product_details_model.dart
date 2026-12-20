import 'package:e_commerce_app/features/home/home_tab/data/models/home_product_model.dart';

import '../../domain/entities/product_details_entity.dart';
import '../../domain/entities/product_review_entity.dart';

class ProductDetailsModel extends ProductDetailsEntity {
  const ProductDetailsModel({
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
    required super.images,
    required super.quantity,
    required super.subcategories,
    required super.reviews,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final product = HomeProductModel.fromJson(json);

    final images = (json['images'] as List? ?? [])
        .map((image) => image.toString())
        .toList();

    final subcategories = (json['subcategory'] as List? ?? [])
        .map((item) {
          final subcategory = item as Map<String, dynamic>;
          return subcategory['name']?.toString() ?? '';
        })
        .where((name) => name.isNotEmpty)
        .toList();

    final reviews = (json['reviews'] as List? ?? []).map((item) {
      final review = item as Map<String, dynamic>;
      final user = review['user'] as Map<String, dynamic>? ?? {};

      return ProductReviewEntity(
        id: review['_id']?.toString() ?? '',
        userName: user['name']?.toString() ?? 'Anonymous',
        review: review['review']?.toString() ?? '',
        rating: (review['rating'] as num?)?.toDouble() ?? 0,
        createdAt: DateTime.tryParse(review['createdAt']?.toString() ?? ''),
      );
    }).toList();

    return ProductDetailsModel(
      id: product.id,
      title: product.title,
      description: product.description,
      price: product.price,
      priceAfterDiscount: product.priceAfterDiscount,
      imageCover: product.imageCover,
      sold: product.sold,
      ratingsAverage: product.ratingsAverage,
      ratingsQuantity: product.ratingsQuantity,
      categoryName: product.categoryName,
      brandName: product.brandName,
      createdAt: product.createdAt,
      images: images,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      subcategories: subcategories,
      reviews: reviews,
    );
  }
}
