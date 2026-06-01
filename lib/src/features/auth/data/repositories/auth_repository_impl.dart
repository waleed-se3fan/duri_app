import 'package:duri/src/imports/core_imports.dart';
import 'package:duri/src/imports/packages_imports.dart';

import 'package:duri/src/features/auth/domain/entities/user.dart';
import 'package:duri/src/features/auth/domain/repositories/auth_repository.dart';

/// Concrete implementation of [AuthRepository] that talks to the Node.js
/// REST API through [AuthService].
class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService = AuthService.instance;

  // ---------------------------------------------------------------------------
  // Auth-state stream
  // ---------------------------------------------------------------------------

  /// Maps the raw user map emitted by [AuthService] into typed [AppUser]s.
  ///
  /// The user map shape is the MongoDB document returned by `getPublicProfile()`:
  /// `{ _id, name, email, phone, role, ... }`.
  @override
  Stream<AppUser?> get onAuthStateChanged {
    return _authService.authStateChanges.map((user) {
      if (user == null) return null;
      return _mapUser(user);
    });
  }

  // ---------------------------------------------------------------------------
  // Login
  // ---------------------------------------------------------------------------

  /// Signs in with email + password.
  ///
  /// On success, [AuthService] returns the user map extracted from
  /// `response.data['data']['user']`.
  @override
  FutureEither<AppUser> login({
    required String email,
    required String password,
  }) async {
    final result =
        await _authService.login(email: email, password: password);

    return result.flatMap((user) {
      if (user == null) {
        return left(const ServerFailure('Login failed: no user data returned'));
      }
      return right(_mapUser(user));
    });
  }

  // ---------------------------------------------------------------------------
  // Sign Up
  // ---------------------------------------------------------------------------

  @override
  FutureEither<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final result = await _authService.signUp(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );

    return result.flatMap((user) {
      if (user == null) {
        return left(
            const ServerFailure('Sign-up failed: no user data returned'));
      }
      return right(_mapUser(user));
    });
  }

  // ---------------------------------------------------------------------------
  // Forgot Password
  // ---------------------------------------------------------------------------

  @override
  FutureEither<void> forgotPassword({required String email}) {
    return _authService.forgotPassword(email: email);
  }

  // ---------------------------------------------------------------------------
  // Logout
  // ---------------------------------------------------------------------------

  @override
  FutureEither<void> logout() {
    return _authService.logout();
  }

  // ---------------------------------------------------------------------------
  // Check auth state
  // ---------------------------------------------------------------------------

  /// Calls `GET /users/me` to verify if a valid token is still stored.
  ///
  /// The response data shape is the user document directly:
  /// `{ _id, name, email, ... }`.
  @override
  FutureEither<AppUser?> checkAuthState() async {
    final result = await _authService.getCurrentUser();

    return result.map((user) {
      if (user == null) return null;
      return _mapUser(user);
    });
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  /// Converts a raw MongoDB user document map into an [AppUser].
  ///
  /// MongoDB documents use `_id`; the backend's `getPublicProfile()` keeps that
  /// key, so we read `_id` (not `id`).
  AppUser _mapUser(Map<String, dynamic> user) {
    return AppUser(
      id: (user['_id'] ?? user['id'] ?? '').toString(),
      email: (user['email'] as String?) ?? '',
      name: user['name'] as String?,
      photoUrl: user['photoUrl'] as String?,
    );
  }
}
