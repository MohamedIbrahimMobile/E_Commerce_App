import 'package:e_commerce_app/core/network/api_result.dart';
import 'package:e_commerce_app/features/ui/auth/data/model/request/auth/login/login_request_dto.dart';
import 'package:e_commerce_app/features/ui/auth/data/model/response/auth/auth_response_dto.dart';
import 'package:e_commerce_app/features/ui/auth/data/model/request/auth/register/register_request_dto.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResult<AuthResponseDto>>login(LoginRequestDto loginRequest);
  Future<ApiResult<AuthResponseDto>>register(RegisterRequestDto registerRequest);
}
