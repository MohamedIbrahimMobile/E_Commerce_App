import 'package:e_commerce_app/core/network/api_result.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/login/login_request.dart';
import 'package:injectable/injectable.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepository _authRepository;
  LoginUseCase({required AuthRepository authRepository})
      : _authRepository = authRepository;

   Future<ApiResult<void>>call (LoginRequest loginRequest){
     return _authRepository.login(loginRequest);
   }
}
