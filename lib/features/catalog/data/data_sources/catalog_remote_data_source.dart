import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/features/home/home_tab/data/models/home_product_model.dart';
import '../../domain/entities/catalog_page_entity.dart';

class CatalogRemoteDataSource {
  final ApiService apiService;

  CatalogRemoteDataSource(this.apiService);

  Future<CatalogPageEntity> getProducts({
    required String id,
    required String type,
    required int page,
  }) async {
    final response = await apiService.get(
      endpoint: ApiEndpoints.products,
      queryParameters: {type: id, 'page': page, 'limit': 20},
    );

    final List<dynamic> data = response.data['data'];

    final products = data
        .map((item) => HomeProductModel.fromJson(item as Map<String, dynamic>))
        .toList();

    final totalPages = (response.data['metadata']['numberOfPages'] as num)
        .toInt();

    return CatalogPageEntity(products: products, totalPages: totalPages);
  }
}
