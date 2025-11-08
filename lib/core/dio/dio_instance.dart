import 'package:dio/dio.dart';
import 'package:emehanika_example/core/dio/core_interceptor.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioInstance {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://newsapi.org/v2/',
    headers: {'x-api-key': dotenv.env['NEWS_API_KEY'] ?? ''},
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
  ))
    ..interceptors.add(CoreInterceptor());
}
