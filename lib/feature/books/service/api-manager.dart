import 'package:books/env.dart';
import 'package:dio/dio.dart';

class ApiManager {
  static Dio? _dio;

  static initDio() {
    _dio = Dio();
    BaseOptions options = BaseOptions(baseUrl: Env.apiBaseUrl);
    _dio!.options = options;
    _dio!.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
  }

  static Future<Dio> getDio() async {
    if (_dio == null) {
      initDio();
    }
    return _dio!;
  }
}
