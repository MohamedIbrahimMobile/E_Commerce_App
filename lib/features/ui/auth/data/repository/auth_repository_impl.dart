import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:e_commerce_app/core/cache/shared_prefs/shared_prefs_utils.dart';
import 'package:e_commerce_app/core/errors/app_errors.dart';
import 'package:e_commerce_app/core/network/api_result.dart';
import 'package:e_commerce_app/core/utils/connectivity_extensions.dart';
import 'package:e_commerce_app/features/ui/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:e_commerce_app/features/ui/auth/data/mappers/register_request_mapper.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/login/login_request.dart';
import 'package:e_commerce_app/features/ui/auth/domain/entities/request/register/register_request.dart';
import 'package:e_commerce_app/features/ui/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';
import '../mappers/login_request_mapper.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final Connectivity _connectivity;
  final SharedPrefsUtils _prefsUtils;

  AuthRepositoryImpl({
    required AuthRemoteDataSource authRemoteDataSource,
    required Connectivity connectivity,
    required SharedPrefsUtils prefsUtils,
  })  : _authRemoteDataSource = authRemoteDataSource,
        _connectivity = connectivity,
        _prefsUtils = prefsUtils;

  @override
  Future<ApiResult<void>> login(LoginRequest loginRequest) async {
    if (await _connectivity.isConnected()) {
      var apiResult = await _authRemoteDataSource.login(loginRequest.toLoginRequestDto());
      if (apiResult.isSuccess && apiResult.getData?.token != null) {
        await _prefsUtils.saveData(key: 'token', value: apiResult.getData!.token!);
        return apiResult;
      } else {
        return apiResult;
      }
    } else {
      return ErrorApiResult(errorMessage: NetworkError());
    }
  }

  @override
  Future<ApiResult<void>> register(RegisterRequest registerRequest) async {
    if (await _connectivity.isConnected()) {
      var apiResult = await _authRemoteDataSource.register(registerRequest.toRegisterRequestDto());
      if (apiResult.isSuccess && apiResult.getData?.token != null) {
        await _prefsUtils.saveData(key: 'token', value: apiResult.getData!.token!);
        return apiResult;
      } else {
        return apiResult;
      }
    } else {
      return ErrorApiResult(errorMessage: NetworkError());
    }
  }
}
