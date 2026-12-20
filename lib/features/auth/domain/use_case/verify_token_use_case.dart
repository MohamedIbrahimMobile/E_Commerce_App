import 'package:e_commerce_app/features/auth/domain/repositories/auth_repository.dart';

class VerifyTokenUseCase {
  final AuthRepository repository;

  VerifyTokenUseCase(this.repository);

  Future<bool> call() {
    return repository.verifyToken();
  }
}
