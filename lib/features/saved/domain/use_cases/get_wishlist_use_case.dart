import '../entities/saved_product_entity.dart';
import '../repositories/saved_repository.dart';

class GetWishlistUseCase {
  final SavedRepository _repository;

  GetWishlistUseCase(this._repository);

  Future<List<SavedProductEntity>> call() {
    return _repository.getWishlist();
  }
}
