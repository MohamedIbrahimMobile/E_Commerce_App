import '../../domain/entities/cart_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../data_sources/cart_remote_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource _remoteDataSource;

  CartRepositoryImpl(this._remoteDataSource);

  @override
  Future<CartEntity> getCart() {
    return _remoteDataSource.getCart();
  }

  @override
  Future<CartEntity> addToCart(String productId) {
    return _remoteDataSource.addToCart(productId);
  }

  @override
  Future<CartEntity> updateCartQuantity(String productId, int count) {
    return _remoteDataSource.updateCartQuantity(productId, count);
  }

  @override
  Future<CartEntity> removeFromCart(String productId) {
    return _remoteDataSource.removeFromCart(productId);
  }

  @override
  Future<void> clearCart() {
    return _remoteDataSource.clearCart();
  }
}
