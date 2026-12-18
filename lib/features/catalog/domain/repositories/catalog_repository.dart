import '../entities/catalog_page_entity.dart';

abstract class CatalogRepository {
  Future<CatalogPageEntity> getProducts({
    required String id,
    required String type,
    required int page,
  });
}
