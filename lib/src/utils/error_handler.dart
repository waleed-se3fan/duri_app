import 'package:dio/dio.dart';

class AppErrorHandler {
  static String format(dynamic error) {
    if (error is String) return error;

    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return 'Connection timed out. Please check your internet and try again.';
        case DioExceptionType.sendTimeout:
          return 'Request sending timed out. Please try again.';
        case DioExceptionType.receiveTimeout:
          return 'Server is taking too long to respond. Please try again later.';
        case DioExceptionType.badCertificate:
          return 'Secure connection failed due to an invalid certificate.';
        case DioExceptionType.cancel:
          return 'Request was cancelled.';
        case DioExceptionType.connectionError:
          return 'Unable to connect to the server. Please check your network or verify if the API is online.';
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          final responseData = error.response?.data;
          
          if (responseData is Map && responseData.containsKey('message')) {
            return responseData['message'].toString();
          } else if (responseData is Map && responseData.containsKey('error')) {
            return responseData['error'].toString();
          }

          if (statusCode == 400) return 'Invalid request. Please check your inputs.';
          if (statusCode == 401) return 'Unauthorized. Please log in again.';
          if (statusCode == 403) return 'Access denied. You do not have permission.';
          if (statusCode == 404) return 'Requested resource not found.';
          if (statusCode == 500) return 'Internal server error. Please try again later.';
          return 'Server returned an error ($statusCode).';
        case DioExceptionType.unknown:
          if (error.message != null && error.message!.contains('XMLHttpRequest')) {
            return 'Network/CORS error: Connection refused or blocked by cross-origin security rules.';
          }
          return error.message ?? 'An unknown network error occurred.';
      }
    }

    try {
      if (error?.message != null) return error.message;
      if (error?.toString() != null) return error.toString();
    } catch (_) {}

    return 'An unexpected error occurred';
  }
}

