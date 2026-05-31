import '../imports/core_imports.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();
  static late final Dio dio;

  static String get baseUrl => _getBaseUrl();

  static Future<void> init() async {
    dio = Dio(
      BaseOptions(
        baseUrl: _getBaseUrl(),
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          AppLogger.info('🌐 [DIO] REQUEST[${options.method}] => PATH: ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.info('✅ [DIO] RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          final statusCode = e.response?.statusCode;
          final isAuthMe = e.requestOptions.path.endsWith('/auth/me');

          if (isAuthMe) {
            AppLogger.info('🔒 [DIO] Auth check (/auth/me) resolved as unauthenticated (status: ${statusCode ?? 'connection'})');
            return handler.resolve(
              Response(
                requestOptions: e.requestOptions,
                data: null,
                statusCode: statusCode ?? 200,
              ),
            );
          }

          if (statusCode == 401) {
            AppLogger.info('🔒 [DIO] Unauthorized (unauthenticated) => PATH: ${e.requestOptions.path}');
          } else {
            AppLogger.warning('⚠️ [DIO] ERROR[${statusCode ?? 'connection'}] => PATH: ${e.requestOptions.path}');
          }
          return handler.next(e);
        },
      ),
    );

    await StorageService.instance.init();
  }

  static String _getBaseUrl() {
    return dotenv.get('API_BASE_URL', fallback: '');
  }
}
