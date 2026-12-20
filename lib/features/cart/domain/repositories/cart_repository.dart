import '../entities/cart_entity.dart';

abstract class CartRepository {
  Future<CartEntity> getCart();
  Future<CartEntity> addToCart(String productId);
  Future<CartEntity> updateCartQuantity(String productId, int count);
  Future<CartEntity> removeFromCart(String productId);
  Future<void> clearCart();
}
