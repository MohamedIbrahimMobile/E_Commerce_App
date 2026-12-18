import '../../domain/entities/catalog_page_entity.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../data_sources/catalog_remote_data_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remoteDataSource;

  CatalogRepositoryImpl(this.remoteDataSource);

  @override
  Future<CatalogPageEntity> getProducts({
    required String id,
    required String type,
    required int page,
  }) {
    return remoteDataSource.getProducts(id: id, type: type, page: page);
  }
}
