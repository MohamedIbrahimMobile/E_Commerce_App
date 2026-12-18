import 'package:e_commerce_app/features/auth/domain/repositories/auth_repository.dart';

class VerifyResetCodeUseCase {
  final AuthRepository repository;

  VerifyResetCodeUseCase(this.repository);

  Future<void> call({required String resetCode}) {
    return repository.verifyResetCode(resetCode: resetCode);
  }
}
