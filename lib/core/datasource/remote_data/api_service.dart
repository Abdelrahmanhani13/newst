import 'package:dio/dio.dart';
import 'package:news_app/core/datasource/remote_data/api_config.dart';
import 'package:news_app/core/datasource/remote_data/dio_config.dart';

class ApiService {
  //* we apply singleton here 👍
  //? open emoji with windows + .
  static final ApiService _instance = ApiService._internal();
  late final Dio _dio;

  factory ApiService() => _instance;
  
  ApiService._internal() {
    _dio = DioConfig.createDio();
  }

  Future<dynamic> get(String endPoint, {Map<String, dynamic>? params}) async {
    final String url = 'https://${ApiConfig.baseUrl}/v2/$endPoint';

    try {
      final Response response = await _dio.get(url, queryParameters: params);
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch data: $e');
    }
  }

  Future<dynamic> post(String endPoint, {String? baseUrl, Map<String, dynamic>? body}) async {
    final String url = 'https://${baseUrl ?? ApiConfig.authBaseUrl}/$endPoint';

    try {
      final Response response = await _dio.post(url, data: body);
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to post data: $e');
    }
  }

  Future<dynamic> put(String endPoint, {String? baseUrl, Map<String, dynamic>? body}) async {
    final String url = 'https://${baseUrl ?? ApiConfig.authBaseUrl}/$endPoint';

    try {
      final Response response = await _dio.put(url, data: body);
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to put data: $e');
    }
  }

  Future<dynamic> delete(String endPoint, {String? baseUrl, Map<String, dynamic>? body}) async {
    final String url = 'https://${baseUrl ?? ApiConfig.authBaseUrl}/$endPoint';

    try {
      final Response response = await _dio.delete(url, data: body);
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to delete data: $e');
    }
  }

  void _handleDioError(DioException e) {
    if (e.response != null) {
      throw Exception('Server error: ${e.response?.statusCode} - ${e.response?.data}');
    } else {
      throw Exception('Network error: ${e.message}');
    }
  }
}
