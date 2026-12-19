import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository _repository;

  AddToCartUseCase(this._repository);

  Future<CartEntity> call(String productId) {
    return _repository.addToCart(productId);
  }
}
