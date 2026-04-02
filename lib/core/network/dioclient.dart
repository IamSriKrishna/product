import 'package:dio/dio.dart';
import 'package:interview/core/app/app_url.dart';

class Dioclient {
  late final Dio _dio;

  Dioclient() : _dio = Dio(BaseOptions(baseUrl: AppUrl.baseUrl));

  Future<Response> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }
}
