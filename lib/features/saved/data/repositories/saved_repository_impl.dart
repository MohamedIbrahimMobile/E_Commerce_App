import '../../domain/entities/saved_product_entity.dart';
import '../../domain/repositories/saved_repository.dart';
import '../data_sources/saved_remote_data_source.dart';

class SavedRepositoryImpl implements SavedRepository {
  final SavedRemoteDataSource _remoteDataSource;

  SavedRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<SavedProductEntity>> getWishlist() {
    return _remoteDataSource.getWishlist();
  }

  @override
  Future<void> addToWishlist(String productId) {
    return _remoteDataSource.addToWishlist(productId);
  }

  @override
  Future<void> removeFromWishlist(String productId) {
    return _remoteDataSource.removeFromWishlist(productId);
  }
}
