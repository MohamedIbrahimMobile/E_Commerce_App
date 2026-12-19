import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

abstract class SavedRepository {
  Future<List<HomeProductEntity>> getWishlist();
  Future<void> addToWishlist(String productId);
  Future<void> removeFromWishlist(String productId);
}
