import '../entities/product_details_entity.dart';
import '../repositories/product_details_repository.dart';

class GetProductDetailsUseCase {
  final ProductDetailsRepository repository;

  GetProductDetailsUseCase(this.repository);

  Future<ProductDetailsEntity> call(String productId) {
    return repository.getProductDetails(productId);
  }
}
