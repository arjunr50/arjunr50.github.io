import 'package:dio/dio.dart';

import '../config/api_config.dart';
import 'api_exception.dart';

class ApiClient {
  ApiClient({Dio? dio}) : _dio = dio ?? createDio();

  final Dio _dio;

  static Dio createDio() {
    return Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.timeout,
        receiveTimeout: ApiConfig.timeout,
        headers: {'X-API-Key': ApiConfig.apiKey},
        responseType: ResponseType.json,
        validateStatus: (_) => true,
      ),
    );
  }

  Future<Object?> get(String path) async {
    final Response<Object?> response;
    try {
      response = await _dio.get<Object?>(path);
    } on DioException catch (error) {
      throw ApiException(_describe(error, path));
    }

    final statusCode = response.statusCode ?? 0;
    final envelope = response.data;
    if (envelope is! Map<String, dynamic>) {
      throw ApiException('Response is not a JSON object', statusCode: statusCode);
    }
    if (statusCode >= 400 || envelope['success'] != true) {
      throw ApiException(envelope['description']?.toString() ?? 'Request to $path failed', statusCode: statusCode);
    }
    return envelope['data'];
  }

  void close() => _dio.close();

  String _describe(DioException error, String path) {
    final url = '${ApiConfig.baseUrl}$path';
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => 'Request to $url timed out after ${ApiConfig.timeout.inSeconds}s',
      DioExceptionType.connectionError => 'Could not reach $url',
      _ => 'Request to $url failed: ${error.message ?? error.type.name}',
    };
  }
}
