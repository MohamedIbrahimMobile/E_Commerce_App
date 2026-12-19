import '../entities/saved_product_entity.dart';

abstract class SavedRepository {
  Future<List<SavedProductEntity>> getWishlist();
  Future<void> addToWishlist(String productId);
  Future<void> removeFromWishlist(String productId);
}
