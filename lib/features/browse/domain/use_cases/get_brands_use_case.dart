import '../entities/brand_entity.dart';
import '../repositories/browse_repository.dart';

class GetBrandsUseCase {
  final BrowseRepository repository;

  GetBrandsUseCase(this.repository);

  Future<List<BrandEntity>> call() {
    return repository.getBrands();
  }
}