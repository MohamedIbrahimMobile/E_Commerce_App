import '../repositories/saved_repository.dart';

class AddToWishlistUseCase {
  final SavedRepository _repository;

  AddToWishlistUseCase(this._repository);

  Future<void> call(String productId) {
    return _repository.addToWishlist(productId);
  }
}
