import 'package:e_commerce_app/core/network/api_result.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/register/register_request.dart';
import 'package:e_commerce_app/features/ui/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUseCase {
  final AuthRepository _authRepository;
  RegisterUseCase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  Future<ApiResult<void>> call(RegisterRequest registerRequest){
   return _authRepository.register(registerRequest);
  }
}
