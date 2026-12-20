import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

import '../repositories/search_repository.dart';

class SearchProductsUseCase {
  final SearchRepository repository;

  SearchProductsUseCase(this.repository);

  Future<List<HomeProductEntity>> call(String keyword) {
    return repository.searchProducts(keyword);
  }
}
