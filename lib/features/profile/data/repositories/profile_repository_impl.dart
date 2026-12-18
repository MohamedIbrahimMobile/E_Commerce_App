import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:e_commerce_app/features/auth/data/model/user_model.dart';
import 'package:e_commerce_app/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:e_commerce_app/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final SharedPrefsUtils sharedPrefs;

  ProfileRepositoryImpl(this.remoteDataSource, this.sharedPrefs);

  @override
  Future<UserModel> getProfile() async {
    return await remoteDataSource.getProfile();
  }

  @override
  Future<String> updateProfile({
    required String name,
    required String phone,
  }) async {
    return await remoteDataSource.updateProfile(name: name, phone: phone);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String rePassword,
  }) async {
    final token = await remoteDataSource.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      rePassword: rePassword,
    );

    if (token.isEmpty) {
      throw Exception('Password changed but no token was returned.');
    }

    await sharedPrefs.saveToken(token);
  }
}
