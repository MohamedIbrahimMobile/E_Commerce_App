import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import '../models/cart_model.dart';

class CartRemoteDataSource {
  final ApiService _apiService;

  CartRemoteDataSource(this._apiService);

  Future<CartModel> getCart() async {
    final response = await _apiService.get(endpoint: ApiEndpoints.cart);
    return CartModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<CartModel> addToCart(String productId) async {
    final response = await _apiService.post(
      endpoint: ApiEndpoints.cart,
      data: {'productId': productId},
    );
    return CartModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<CartModel> updateCartQuantity(String productId, int count) async {
    final response = await _apiService.put(
      endpoint: '${ApiEndpoints.cart}/$productId',
      data: {'count': count},
    );
    return CartModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<CartModel> removeFromCart(String productId) async {
    final response = await _apiService.delete(
      endpoint: '${ApiEndpoints.cart}/$productId',
    );
    return CartModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> clearCart() async {
    await _apiService.delete(endpoint: ApiEndpoints.cart);
  }
}
