import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/network/api_endpoints.dart';

import '../../domain/entities/brand_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../models/brand_model.dart';
import '../models/category_model.dart';

class BrowseRemoteDataSource {
  final ApiService apiService;

  BrowseRemoteDataSource(this.apiService);

  Future<List<T>> _getAllPages<T>({
    required String endpoint,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    final List<T> items = [];
    int currentPage = 1;
    int totalPages = 1;

    do {
      final response = await apiService.get(
        endpoint: endpoint,
        queryParameters: {'page': currentPage, 'limit': 40},
      );

      final List<dynamic> data = response.data['data'];

      items.addAll(data.map((item) => fromJson(item as Map<String, dynamic>)));

      totalPages = (response.data['metadata']['numberOfPages'] as num).toInt();
      currentPage++;
    } while (currentPage <= totalPages);

    return items;
  }

  Future<List<CategoryEntity>> getCategories() {
    return _getAllPages<CategoryEntity>(
      endpoint: ApiEndpoints.categories,
      fromJson: CategoryModel.fromJson,
    );
  }

  Future<List<BrandEntity>> getBrands() {
    return _getAllPages<BrandEntity>(
      endpoint: ApiEndpoints.brands,
      fromJson: BrandModel.fromJson,
    );
  }
}
