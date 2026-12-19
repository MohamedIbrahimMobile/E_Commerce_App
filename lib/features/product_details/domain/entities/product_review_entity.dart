class ProductReviewEntity {
  final String id;
  final String userName;
  final String review;
  final double rating;
  final DateTime? createdAt;

  const ProductReviewEntity({
    required this.id,
    required this.userName,
    required this.review,
    required this.rating,
    this.createdAt,
  });
}
