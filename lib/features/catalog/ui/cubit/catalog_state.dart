import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

enum CatalogStatus { initial, loading, success, failure }

class CatalogState {
  final CatalogStatus status;
  final List<HomeProductEntity> products;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;
  final String? errorMessage;

  const CatalogState({
    this.status = CatalogStatus.initial,
    this.products = const [],
    this.currentPage = 1,
    this.totalPages = 1,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  bool get hasMore => currentPage < totalPages;

  CatalogState copyWith({
    CatalogStatus? status,
    List<HomeProductEntity>? products,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    String? errorMessage,
  }) {
    return CatalogState(
      status: status ?? this.status,
      products: products ?? this.products,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage,
    );
  }
}
