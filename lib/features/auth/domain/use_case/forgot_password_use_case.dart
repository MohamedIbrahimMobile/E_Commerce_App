

import 'package:e_commerce_app/features/auth/domain/repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository repository;

  ForgotPasswordUseCase(this.repository);

  Future<String> call({required String email}) {
    return repository.forgotPassword(email: email);
  }
}
