import '../repositories/saved_repository.dart';

class RemoveFromWishlistUseCase {
  final SavedRepository _repository;

  RemoveFromWishlistUseCase(this._repository);

  Future<void> call(String productId) {
    return _repository.removeFromWishlist(productId);
  }
}
