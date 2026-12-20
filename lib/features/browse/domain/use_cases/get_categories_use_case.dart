import '../entities/category_entity.dart';
import '../repositories/browse_repository.dart';

class GetCategoriesUseCase {
  final BrowseRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntity>> call() {
    return repository.getCategories();
  }
}
