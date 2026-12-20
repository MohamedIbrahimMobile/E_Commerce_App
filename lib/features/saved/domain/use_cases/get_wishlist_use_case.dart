import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import '../repositories/saved_repository.dart';

class GetWishlistUseCase {
  final SavedRepository _repository;

  GetWishlistUseCase(this._repository);

  Future<List<HomeProductEntity>> call() {
    return _repository.getWishlist();
  }
}
