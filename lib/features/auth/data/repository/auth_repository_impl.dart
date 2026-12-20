import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';
import 'package:e_commerce_app/core/network/api_exception.dart';
import 'package:e_commerce_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:e_commerce_app/features/auth/domain/entities/user_entity.dart';
import 'package:e_commerce_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPrefsUtils sharedPrefs;

  AuthRepositoryImpl(this.remoteDataSource, this.sharedPrefs);

  @override
  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  }) async {
    final user = await remoteDataSource.signUp(
      name: name,
      email: email,
      password: password,
      rePassword: rePassword,
      phone: phone,
    );

    await _saveToken(user.token);
    return user;
  }

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    final user = await remoteDataSource.signIn(
      email: email,
      password: password,
    );

    await _saveToken(user.token);
    return user;
  }

  Future<void> _saveToken(String token) async {
    if (token.isEmpty) {
      throw const ApiException('Authentication token was not returned.');
    }

    await sharedPrefs.saveToken(token);
  }

  @override
  Future<String> forgotPassword({required String email}) {
    return remoteDataSource.forgotPassword(email: email);
  }

  @override
  Future<void> verifyResetCode({required String resetCode}) {
    return remoteDataSource.verifyResetCode(resetCode: resetCode);
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    await remoteDataSource.resetPassword(
      email: email,
      newPassword: newPassword,
    );

    await sharedPrefs.clearToken();
  }

  @override
  Future<bool> verifyToken() async {
    final token = sharedPrefs.token;

    if (token == null || token.isEmpty) {
      return false;
    }

    try {
      final isValid = await remoteDataSource.verifyToken();

      if (!isValid) {
        await sharedPrefs.clearToken();
      }

      return isValid;
    } on DioException catch (error) {
      if (error.response?.statusCode == 401) {
        await sharedPrefs.clearToken();
        return false;
      }

      rethrow;
    } on ApiException {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    await sharedPrefs.clearToken();
  }
}
