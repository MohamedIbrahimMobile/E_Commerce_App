import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class RemoveFromCartUseCase {
  final CartRepository _repository;

  RemoveFromCartUseCase(this._repository);

  Future<CartEntity> call(String productId) {
    return _repository.removeFromCart(productId);
  }
}
