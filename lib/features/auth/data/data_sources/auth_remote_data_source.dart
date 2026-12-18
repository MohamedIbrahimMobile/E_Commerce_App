import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/auth/data/model/user_model.dart';

class AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSource(this.apiService);

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    final response = await apiService.post(
      endpoint: ApiEndpoints.signUp,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'rePassword': rePassword,
        'phone': phone,
      },
    );

    return UserModel.fromAuthResponse(response.data as Map<String, dynamic>);
  }

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await apiService.post(
      endpoint: ApiEndpoints.signIn,
      data: {'email': email, 'password': password},
    );

    return UserModel.fromAuthResponse(response.data as Map<String, dynamic>);
  }

  Future<String> forgotPassword({required String email}) async {
    final response = await apiService.post(
      endpoint: ApiEndpoints.forgotPassword,
      data: {'email': email},
    );

    return response.data['message'].toString();
  }

  Future<void> verifyResetCode({required String resetCode}) async {
    await apiService.post(
      endpoint: ApiEndpoints.verifyResetCode,
      data: {'resetCode': resetCode},
    );
  }

  Future<void> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    await apiService.put(
      endpoint: ApiEndpoints.resetPassword,
      data: {'email': email, 'newPassword': newPassword},
    );
  }

  Future<bool> verifyToken() async {
    final response = await apiService.get(endpoint: ApiEndpoints.verifyToken);

    return response.data['message']?.toString().toLowerCase() == 'verified';
  }
}
