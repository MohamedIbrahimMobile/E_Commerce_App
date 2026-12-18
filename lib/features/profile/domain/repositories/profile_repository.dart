import 'package:e_commerce_app/features/auth/data/model/user_model.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();

  Future<String> updateProfile({required String name, required String phone});

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String rePassword,
  });
}
