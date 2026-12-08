import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_constants.dart';

@module
abstract class GetItModule {

  @lazySingleton
  BaseOptions get baseOptions => BaseOptions(
    sendTimeout: Duration(seconds: 5),
    receiveTimeout: Duration(seconds: 5),
    baseUrl: ApiConstants.baseUrl
  );

  @lazySingleton
  PrettyDioLogger get prettyDioLogger => PrettyDioLogger(
    responseBody: true,
    responseHeader: true
  );

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  Dio provideDio(BaseOptions baseOptions , PrettyDioLogger prettyDioLogger){
    final dio = Dio(baseOptions);
    dio.interceptors.add(prettyDioLogger);
    return dio ;
  }

}
