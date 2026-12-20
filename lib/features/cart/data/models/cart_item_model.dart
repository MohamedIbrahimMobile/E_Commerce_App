import '../../domain/entities/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.id,
    required super.productId,
    required super.title,
    required super.imageCover,
    required super.brandName,
    required super.price,
    required super.count,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'] is Map<String, dynamic>
        ? json['product'] as Map<String, dynamic>
        : <String, dynamic>{};

    final brand = product['brand'] is Map<String, dynamic>
        ? product['brand'] as Map<String, dynamic>
        : <String, dynamic>{};

    return CartItemModel(
      id: json['_id']?.toString() ?? '',
      productId: product.isNotEmpty
          ? product['_id']?.toString() ?? product['id']?.toString() ?? ''
          : json['product']?.toString() ?? '',
      title: product['title']?.toString() ?? '',
      imageCover: product['imageCover']?.toString() ?? '',
      brandName:
          brand['name']?.toString() ??
          product['category']?['name']?.toString() ??
          '',
      price:
          (json['price'] as num?)?.toDouble() ??
          (product['price'] as num?)?.toDouble() ??
          0.0,
      count: (json['count'] as num?)?.toInt() ?? 1,
    );
  }
}
