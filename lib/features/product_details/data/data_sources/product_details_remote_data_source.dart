import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/product_details/data/models/product_details_model.dart';

class ProductDetailsRemoteDataSource {
  final ApiService apiService;

  ProductDetailsRemoteDataSource(this.apiService);

  Future<ProductDetailsModel> getProductDetails(String productId) async {
    final response = await apiService.get(
      endpoint: '${ApiEndpoints.products}/$productId',
    );

    print('Request URL: ${response.requestOptions.uri}');
    print('Product ID: $productId');
    print('Response Data Type: ${response.data['data'].runtimeType}');

    final data = response.data['data'];

    if (data is! Map<String, dynamic>) {
      throw Exception('Invalid product details response.');
    }

    return ProductDetailsModel.fromJson(data);
  }
}
