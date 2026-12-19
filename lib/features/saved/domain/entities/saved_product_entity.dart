class SavedProductEntity {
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
  final bool inBag;

  const SavedProductEntity({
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
    this.inBag = false,
  });

  bool get hasDiscount =>
      priceAfterDiscount != null && priceAfterDiscount! < price;

  double get finalPrice => hasDiscount ? priceAfterDiscount! : price;

  double get discountPercentage {
    if (!hasDiscount || price == 0) return 0;
    return ((price - priceAfterDiscount!) / price) * 100;
  }

  SavedProductEntity copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    double? priceAfterDiscount,
    String? imageCover,
    int? sold,
    double? ratingsAverage,
    int? ratingsQuantity,
    String? categoryName,
    String? brandName,
    bool? inBag,
  }) {
    return SavedProductEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      priceAfterDiscount: priceAfterDiscount ?? this.priceAfterDiscount,
      imageCover: imageCover ?? this.imageCover,
      sold: sold ?? this.sold,
      ratingsAverage: ratingsAverage ?? this.ratingsAverage,
      ratingsQuantity: ratingsQuantity ?? this.ratingsQuantity,
      categoryName: categoryName ?? this.categoryName,
      brandName: brandName ?? this.brandName,
      inBag: inBag ?? this.inBag,
    );
  }
}
