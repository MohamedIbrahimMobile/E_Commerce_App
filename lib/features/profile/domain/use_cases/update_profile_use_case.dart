import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<String> call({required String name, required String phone}) {
    return repository.updateProfile(name: name, phone: phone);
  }
}
