import '../../domain/entities/cart_entity.dart';
import 'cart_item_model.dart';

class CartModel extends CartEntity {
  const CartModel({
    required super.cartId,
    required super.items,
    required super.totalCartPrice,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : <String, dynamic>{};
    final productsList = data['products'] as List? ?? [];

    return CartModel(
      cartId: data['_id']?.toString() ?? json['cartId']?.toString() ?? '',
      items: productsList
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCartPrice: (data['totalCartPrice'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
