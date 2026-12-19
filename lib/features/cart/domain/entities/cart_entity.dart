import 'cart_item_entity.dart';

class CartEntity {
  final String cartId;
  final List<CartItemEntity> items;
  final double totalCartPrice;

  const CartEntity({
    required this.cartId,
    required this.items,
    required this.totalCartPrice,
  });

  int get numOfCartItems => items.fold(0, (sum, item) => sum + item.count);

  bool get isEmpty => items.isEmpty;
}
