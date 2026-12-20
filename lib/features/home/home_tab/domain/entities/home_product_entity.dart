class HomeProductEntity {
  final String id;
  final String title;
  final String description;
  final double price;
  final double? priceAfterDiscount;
  final String imageCover;
  final int sold;
  final double ratingsAverage;
  final int ratingsQuantity;
  final String categoryName;
  final String brandName;
  final DateTime? createdAt;

  const HomeProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.priceAfterDiscount,
    required this.imageCover,
    required this.sold,
    required this.ratingsAverage,
    required this.ratingsQuantity,
    required this.categoryName,
    required this.brandName,
    this.createdAt,
  });

  bool get hasDiscount =>
      priceAfterDiscount != null && priceAfterDiscount! < price;

  double get finalPrice => hasDiscount ? priceAfterDiscount! : price;

  double get discountPercentage {
    if (!hasDiscount || price == 0) return 0;

    return ((price - priceAfterDiscount!) / price) * 100;
  }
}
