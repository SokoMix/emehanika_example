import 'package:dio/dio.dart';
import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/logger/app_logger.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CoreInterceptor extends Interceptor {
  final AppLogger _logger = locator<AppLogger>();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.d(
      'REQUEST[${options.method}] => PATH: ${options.path}',
    );
    _logger.d('Query Parameters: ${options.queryParameters}');
    _logger.d('Headers: ${options.headers}');
    if (options.data != null) {
      _logger.d('Body: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.i(
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    );
    _logger.d('Response Data: ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message;
    
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      message = "No internet connection";
    } else {
      message = "DioException: ${err.response?.statusCode} ${err.response?.data}";
    }
    
    _logger.e(
      'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
      err,
      err.stackTrace,
    );
    _logger.e('Error Message: $message');
    _logger.e('Error Type: ${err.type}');
    if (err.response != null) {
      _logger.e('Response Data: ${err.response?.data}');
    }
    
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      fontSize: 17,
      timeInSecForIosWeb: 5,
    );
    super.onError(err, handler);
  }
}
