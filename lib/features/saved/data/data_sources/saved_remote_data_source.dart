import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/home/home_tab/data/models/home_product_model.dart';

class SavedRemoteDataSource {
  final ApiService _apiService;

  SavedRemoteDataSource(this._apiService);

  Future<List<HomeProductModel>> getWishlist() async {
    final response = await _apiService.get(endpoint: ApiEndpoints.wishlist);

    final dataList = response.data['data'] as List? ?? [];

    return dataList
        .map((e) => HomeProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> addToWishlist(String productId) async {
    await _apiService.post(
      endpoint: ApiEndpoints.wishlist,
      data: {'productId': productId},
    );
  }

  Future<void> removeFromWishlist(String productId) async {
    await _apiService.delete(endpoint: '${ApiEndpoints.wishlist}/$productId');
  }
}
