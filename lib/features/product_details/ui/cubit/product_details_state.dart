import '../../domain/entities/product_details_entity.dart';

enum ProductDetailsStatus { initial, loading, success, failure }

class ProductDetailsState {
  final ProductDetailsStatus status;
  final ProductDetailsEntity? product;
  final String? message;

  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.message,
  });

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    ProductDetailsEntity? product,
    String? message,
    bool clearProduct = false,
    bool clearMessage = false,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: clearProduct ? null : product ?? this.product,
      message: clearMessage ? null : message ?? this.message,
    );
  }
}
