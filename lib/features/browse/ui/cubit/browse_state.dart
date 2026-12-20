import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/category_entity.dart';

enum BrowseStatus { initial, loading, success, failure }

class BrowseState {
  final BrowseStatus status;
  final List<CategoryEntity> categories;
  final List<BrandEntity> brands;
  final String? errorMessage;

  const BrowseState({
    this.status = BrowseStatus.initial,
    this.categories = const [],
    this.brands = const [],
    this.errorMessage,
  });
}
