class CartItemEntity {
  final String id;
  final String productId;
  final String title;
  final String imageCover;
  final String brandName;
  final double price;
  final int count;

  const CartItemEntity({
    required this.id,
    required this.productId,
    required this.title,
    required this.imageCover,
    required this.brandName,
    required this.price,
    required this.count,
  });

  double get totalPrice => price * count;

  CartItemEntity copyWith({
    String? id,
    String? productId,
    String? title,
    String? imageCover,
    String? brandName,
    double? price,
    int? count,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      title: title ?? this.title,
      imageCover: imageCover ?? this.imageCover,
      brandName: brandName ?? this.brandName,
      price: price ?? this.price,
      count: count ?? this.count,
    );
  }
}
