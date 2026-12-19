import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class UpdateCartQuantityUseCase {
  final CartRepository _repository;

  UpdateCartQuantityUseCase(this._repository);

  Future<CartEntity> call(String productId, int count) {
    return _repository.updateCartQuantity(productId, count);
  }
}
