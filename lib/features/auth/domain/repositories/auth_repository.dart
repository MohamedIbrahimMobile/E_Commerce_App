import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  });

  Future<UserEntity> signIn({required String email, required String password});

  Future<String> forgotPassword({required String email});

  Future<void> verifyResetCode({required String resetCode});

  Future<void> resetPassword({
    required String email,
    required String newPassword,
  });

  Future<bool> verifyToken();

  Future<void> signOut();
}
