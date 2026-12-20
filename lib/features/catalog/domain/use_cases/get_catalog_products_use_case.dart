import '../entities/catalog_page_entity.dart';
import '../repositories/catalog_repository.dart';

class GetCatalogProductsUseCase {
  final CatalogRepository repository;

  GetCatalogProductsUseCase(this.repository);

  Future<CatalogPageEntity> call({
    required String id,
    required String type,
    required int page,
  }) {
    return repository.getProducts(id: id, type: type, page: page);
  }
}
