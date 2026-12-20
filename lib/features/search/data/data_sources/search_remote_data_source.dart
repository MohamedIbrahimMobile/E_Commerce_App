import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/features/home/home_tab/data/models/home_product_model.dart';

class SearchRemoteDataSource {
  final ApiService apiService;

  SearchRemoteDataSource(this.apiService);

  Future<List<HomeProductModel>> searchProducts(String keyword) async {
    final response = await apiService.get(
      endpoint: ApiEndpoints.products,
      queryParameters: {'title': keyword, 'page': 1, 'limit': 40},
    );

    final List<dynamic> data = response.data['data'];

    return data
        .map((item) => HomeProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
