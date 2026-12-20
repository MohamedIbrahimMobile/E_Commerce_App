import '../entities/home_product_entity.dart';

abstract class HomeRepository {
  Future<List<HomeProductEntity>> getProducts();
}
