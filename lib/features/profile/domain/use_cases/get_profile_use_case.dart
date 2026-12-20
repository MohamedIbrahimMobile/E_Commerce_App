import 'package:e_commerce_app/features/auth/data/model/user_model.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository repository;

  GetProfileUseCase(this.repository);

  Future<UserModel> call() {
    return repository.getProfile();
  }
}
