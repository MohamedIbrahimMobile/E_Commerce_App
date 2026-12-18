import '../entities/brand_entity.dart';
import '../entities/category_entity.dart';

abstract class BrowseRepository {
  Future<List<CategoryEntity>> getCategories();

  Future<List<BrandEntity>> getBrands();
}