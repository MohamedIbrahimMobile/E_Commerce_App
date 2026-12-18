import 'package:dio/dio.dart';
import 'package:e_commerce_app/core/cache/shared_prefs_utils.dart';

class AuthInterceptor extends Interceptor {
  final SharedPrefsUtils sharedPrefs;

  AuthInterceptor(this.sharedPrefs);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = sharedPrefs.token;

    if (token != null && token.isNotEmpty) {
      options.headers['token'] = token;
    }

    handler.next(options);
  }
}
