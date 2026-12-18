import '../../domain/entities/home_product_entity.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState {
  final HomeStatus status;
  final List<HomeProductEntity> products;
  final List<HomeProductEntity> randomOffers;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.products = const [],
    this.randomOffers = const [],
    this.errorMessage,
  });

  List<HomeProductEntity> get specialOffers =>
      products.where((product) => product.hasDiscount).toList();

  List<HomeProductEntity> get featuredProducts {
    final sorted = [...products];

    sorted.sort((a, b) {
      final aDate = a.createdAt ?? DateTime(2000);
      final bDate = b.createdAt ?? DateTime(2000);
      return bDate.compareTo(aDate);
    });

    return sorted;
  }

  List<HomeProductEntity> get bestSellers {
    final sorted = [...products];
    sorted.sort((a, b) => b.sold.compareTo(a.sold));
    return sorted;
  }

  List<HomeProductEntity> get topRated {
    final sorted = [...products];
    sorted.sort((a, b) => b.ratingsAverage.compareTo(a.ratingsAverage));
    return sorted;
  }
}
