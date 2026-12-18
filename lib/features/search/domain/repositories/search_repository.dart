
import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

abstract class SearchRepository {
  Future<List<HomeProductEntity>> searchProducts(String keyword);
}
