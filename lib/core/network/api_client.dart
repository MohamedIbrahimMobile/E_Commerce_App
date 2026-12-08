import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/network/end_points.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/ui/auth/data/model/request/auth/login/login_request_dto.dart';
import '../../features/ui/auth/data/model/request/auth/register/register_request_dto.dart';
import '../../features/ui/auth/data/model/response/auth/auth_response_dto.dart';
part 'api_client.g.dart';

@injectable
@RestApi()
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio) = _ApiClient;

  @POST(EndPoints.signInApi)
  Future<AuthResponseDto> login(@Body() LoginRequestDto loginRequest);

  @POST(EndPoints.signUpApi)
  Future<AuthResponseDto> register(@Body() RegisterRequestDto registerRequest);
}

