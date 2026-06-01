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
      QueuedInterceptorsWrapper(
        onRequest: (options, handler) async {
          final result =
              await SecureStorageService.instance.read('jwt_token');
          result.fold(
            (_) {},
            (token) {
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              }
            },
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.info(
            '✅ [DIO] RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
          );
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          final statusCode = e.response?.statusCode;
          final isProfileCheck =
              e.requestOptions.path.endsWith('/users/me');

          // Treat a failed profile-check as simply unauthenticated, not an error.
          if (isProfileCheck) {
            AppLogger.info(
              '🔒 [DIO] Profile check (/users/me) resolved as unauthenticated'
              ' (status: ${statusCode ?? 'connection'})',
            );
            return handler.resolve(
              Response(
                requestOptions: e.requestOptions,
                data: null,
                statusCode: statusCode ?? 200,
              ),
            );
          }

          // On 401, clear the stored token so stale sessions are removed.
          if (statusCode == 401) {
            AppLogger.info(
              '🔒 [DIO] Unauthorized — clearing token => PATH: ${e.requestOptions.path}',
            );
            await SecureStorageService.instance.delete('jwt_token');
          } else {
            AppLogger.warning(
              '⚠️ [DIO] ERROR[${statusCode ?? 'connection'}] => PATH: ${e.requestOptions.path}',
            );
          }
          return handler.next(e);
        },
      ),
    );

    // Log outgoing requests.
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          AppLogger.info(
            '🌐 [DIO] REQUEST[${options.method}] => PATH: ${options.path}',
          );
          return handler.next(options);
        },
      ),
    );

    await StorageService.instance.init();
  }

  static String _getBaseUrl() {
    return dotenv.get('API_BASE_URL', fallback: '');
  }
}
