import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/network/api_endpoints.dart';

import '../../domain/entities/home_product_entity.dart';
import '../models/home_product_model.dart';

class HomeRemoteDataSource {
  final ApiService apiService;

  HomeRemoteDataSource(this.apiService);

  Future<List<HomeProductEntity>> getProducts() async {
    final List<HomeProductEntity> products = [];
    int currentPage = 1;
    int totalPages = 1;

    do {
      final response = await apiService.get(
        endpoint: ApiEndpoints.products,
        queryParameters: {'page': currentPage, 'limit': 40},
      );

      final List<dynamic> data = response.data['data'];

      products.addAll(
        data.map(
          (item) => HomeProductModel.fromJson(item as Map<String, dynamic>),
        ),
      );

      totalPages = (response.data['metadata']['numberOfPages'] as num).toInt();
      currentPage++;
    } while (currentPage <= totalPages);

    return products;
  }
}
