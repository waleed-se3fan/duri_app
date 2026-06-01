part of 'auth_bloc.dart';

/// Class representing the state of the authentication process.
class AuthState extends Equatable {
  final bool isLoading;

  const AuthState({required this.isLoading});

  /// Factory constructor for the initial authentication state.
  const AuthState.initial() : isLoading = false;

  /// Returns a copy of this state with the given fields replaced.
  AuthState copyWith({bool? isLoading}) {
    return AuthState(isLoading: isLoading ?? this.isLoading);
  }

  @override
  List<Object?> get props => [isLoading];
}
