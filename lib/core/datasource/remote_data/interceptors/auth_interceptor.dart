import 'package:dio/dio.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/core/datasource/remote_data/api_config.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.uri.host.contains(ApiConfig.baseUrl)) {
      options.queryParameters['apiKey'] = ApiConfig.apiKey;
    }

    if (options.uri.host.contains(ApiConfig.authBaseUrl)) {
      final token = PrefsService().getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    super.onRequest(options, handler);
  }
}