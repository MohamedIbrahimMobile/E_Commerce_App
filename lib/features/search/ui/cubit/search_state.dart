import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

enum SearchStatus { initial, loading, success, empty, failure }

class SearchState {
  final SearchStatus status;
  final List<HomeProductEntity> products;
  final String? errorMessage;

  const SearchState({
    this.status = SearchStatus.initial,
    this.products = const [],
    this.errorMessage,
  });
}
