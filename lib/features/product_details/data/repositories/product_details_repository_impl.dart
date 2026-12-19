import '../../domain/entities/product_details_entity.dart';
import '../../domain/repositories/product_details_repository.dart';
import '../data_sources/product_details_remote_data_source.dart';

class ProductDetailsRepositoryImpl implements ProductDetailsRepository {
  final ProductDetailsRemoteDataSource remoteDataSource;

  ProductDetailsRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProductDetailsEntity> getProductDetails(String productId) {
    return remoteDataSource.getProductDetails(productId);
  }
}
