import 'package:fpdart/fpdart.dart';
import 'package:dio/dio.dart';

import '../imports/core_imports.dart';

/// A reusable generic function to handle potential exceptions in async tasks
/// and map them to the [Either] type matching [FutureEither<T>].
///
/// If [requiresNetwork] is `true` and [isNetworkAvailable] returns `false`,
/// the [action] will not be executed and a [NetworkFailure] will be returned.
FutureEither<T> runTask<T>(
  Future<T> Function() action, {
  bool requiresNetwork = false,
}) async {
  // On web, the browser enforces its own connectivity rules.
  // Skip the pre-flight connectivity check — Dio handles failures gracefully.
  if (requiresNetwork && !kIsWeb) {
    final hasNetwork = await InternetConnectionService().hasConnection();

    if (!hasNetwork) {
      AppLogger.warning('Network unavailable for task');
      showGlobalToast(
        message:
            'No internet connection. Please check your connection and try again.',
        status: 'warning',
      );
      return left(
        const NetworkFailure(
          'No internet connection. Please check your connection and try again.',
        ),
      );
    }
  }

  try {
    final result = await action();
    return right(result);
  } catch (error, stackTrace) {
    final errorMessage = AppErrorHandler.format(error);

    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      if (statusCode == 401) {
        AppLogger.info('🔒 Task unauthorized: Session check resolved as unauthenticated');
      } else {
        AppLogger.warning('⚠️ Task network issue: $errorMessage (status: ${statusCode ?? 'connection'})');
      }
    } else {
      AppLogger.error('❌ Task execution failed $error', [error, stackTrace]);
    }

    return left(ServerFailure(errorMessage, error: error));
  }
}
