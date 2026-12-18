import 'package:e_commerce_app/core/network/api_endpoints.dart';
import 'package:e_commerce_app/core/network/api_service.dart';
import 'package:e_commerce_app/features/auth/data/model/user_model.dart';

class ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSource(this.apiService);

  Future<UserModel> getProfile() async {
    final response = await apiService.get(endpoint: ApiEndpoints.getMe);

    return UserModel.fromProfileResponse(response.data as Map<String, dynamic>);
  }

  Future<String> updateProfile({
    required String name,
    required String phone,
  }) async {
    final response = await apiService.put(
      endpoint: ApiEndpoints.updateMe,
      data: {'name': name, 'phone': phone},
    );

    return response.data['message']?.toString() ?? '';
  }

  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String rePassword,
  }) async {
    final response = await apiService.put(
      endpoint: ApiEndpoints.changeMyPassword,
      data: {
        'currentPassword': currentPassword,
        'password': newPassword,
        'rePassword': rePassword,
      },
    );

    return response.data['token']?.toString() ?? '';
  }
}
