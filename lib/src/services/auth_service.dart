import 'dart:async';
import '../utils/utils.dart';
import '../config/app_config.dart';
import 'secure_storage_service.dart';
import 'package:dio/dio.dart';

/// Key used to persist the JWT token in [SecureStorageService].
const String _kTokenKey = 'jwt_token';

/// Service responsible for all authentication API calls.
///
/// Manages a local auth-state stream because the custom REST backend does not
/// provide a native real-time auth channel (unlike Firebase/Supabase).
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  Dio get _dio => AppConfig.dio;
  SecureStorageService get _secure => SecureStorageService.instance;

  /// Broadcasts the current authenticated user map, or `null` when signed out.
  final StreamController<Map<String, dynamic>?> _authStateController =
      StreamController<Map<String, dynamic>?>.broadcast();

  Stream<Map<String, dynamic>?> get authStateChanges =>
      _authStateController.stream;

  // ---------------------------------------------------------------------------
  // Login
  // ---------------------------------------------------------------------------

  /// Authenticates the user and persists the returned JWT.
  ///
  /// Response shape: `{ success, message, data: { user: {...}, token: "..." } }`
  FutureEither<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    return runTask(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      // Unwrap the standard API envelope: data → { user, token }
      final payload =
          (response.data!['data'] as Map<String, dynamic>?) ?? {};
      final token = payload['token'] as String?;
      final user = payload['user'] as Map<String, dynamic>?;

      // Persist token so subsequent requests can attach it.
      if (token != null && token.isNotEmpty) {
        await _secure.write(_kTokenKey, token);
      }

      // Notify session listeners.
      _authStateController.add(user);
      return user;
    }, requiresNetwork: true);
  }

  // ---------------------------------------------------------------------------
  // Sign Up
  // ---------------------------------------------------------------------------

  /// Creates a new user account then auto-logs in to obtain a JWT.
  ///
  /// The backend `POST /users` endpoint returns only the created user — no
  /// token. A subsequent login call is made automatically.
  FutureEither<Map<String, dynamic>?> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    return runTask(() async {
      await _dio.post<Map<String, dynamic>>('/users', data: {
        'name': name,
        'email': email,
        'password': password,
        'phone': phone,
      });

      // Auto-login to return a session with a token.
      final loginResult =
          await login(email: email, password: password);
      return loginResult.fold((_) => null, (user) => user);
    }, requiresNetwork: true);
  }

  // ---------------------------------------------------------------------------
  // Forgot Password
  // ---------------------------------------------------------------------------

  FutureEither<void> forgotPassword({required String email}) async {
    return runTask(() async {
      await _dio.post<void>(
        '/auth/forgot-password',
        data: {'email': email},
      );
    }, requiresNetwork: true);
  }

  // ---------------------------------------------------------------------------
  // Logout
  // ---------------------------------------------------------------------------

  /// Signs out the user, removes the JWT, and notifies the auth stream.
  FutureEither<void> logout() async {
    return runTask(() async {
      try {
        await _dio.post<void>('/auth/logout');
      } finally {
        // Always clear local state even if the API call fails.
        await _secure.delete(_kTokenKey);
        _authStateController.add(null);
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Get Current User
  // ---------------------------------------------------------------------------

  /// Fetches the authenticated user's profile from `GET /users/me`.
  ///
  /// Response shape: `{ success, message, data: { _id, name, email, ... } }`
  FutureEither<Map<String, dynamic>?> getCurrentUser() async {
    return runTask(() async {
      final response =
          await _dio.get<Map<String, dynamic>>('/users/me');
      // Unwrap envelope → user map (or null if unauthenticated).
      return response.data?['data'] as Map<String, dynamic>?;
    });
  }

  // ---------------------------------------------------------------------------
  // Dispose
  // ---------------------------------------------------------------------------

  void dispose() => _authStateController.close();
}
