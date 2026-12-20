import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/browse_repository.dart';
import '../data_sources/browse_remote_data_source.dart';

class BrowseRepositoryImpl implements BrowseRepository {
  final BrowseRemoteDataSource remoteDataSource;

  BrowseRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<CategoryEntity>> getCategories() {
    return remoteDataSource.getCategories();
  }

  @override
  Future<List<BrandEntity>> getBrands() {
    return remoteDataSource.getBrands();
  }
}