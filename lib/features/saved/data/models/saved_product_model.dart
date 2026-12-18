import '../../domain/entities/saved_product_entity.dart';

class SavedProductModel extends SavedProductEntity {
  const SavedProductModel({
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
    super.inBag,
  });

  factory SavedProductModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'] is Map<String, dynamic>
        ? json['category'] as Map<String, dynamic>
        : <String, dynamic>{};
    final brand = json['brand'] is Map<String, dynamic>
        ? json['brand'] as Map<String, dynamic>
        : <String, dynamic>{};

    return SavedProductModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      priceAfterDiscount: (json['priceAfterDiscount'] as num?)?.toDouble(),
      imageCover: json['imageCover']?.toString() ?? '',
      sold: (json['sold'] as num?)?.toInt() ?? 0,
      ratingsAverage: (json['ratingsAverage'] as num?)?.toDouble() ?? 0.0,
      ratingsQuantity: (json['ratingsQuantity'] as num?)?.toInt() ?? 0,
      categoryName: category['name']?.toString() ?? '',
      brandName: brand['name']?.toString() ?? '',
    );
  }
}
