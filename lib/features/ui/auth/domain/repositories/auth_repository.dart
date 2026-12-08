import 'package:e_commerce_app/core/network/api_result.dart';
import '../entities/request/login/login_request.dart';
import '../entities/request/register/register_request.dart';

abstract class AuthRepository {
  Future<ApiResult<void>> login(LoginRequest loginRequest);

  Future<ApiResult<void>> register(RegisterRequest registerRequest);
}