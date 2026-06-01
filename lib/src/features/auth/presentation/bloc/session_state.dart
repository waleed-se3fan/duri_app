part of 'session_bloc.dart';

/// Enum representing the status of the current user session.
enum SessionStatus { unknown, authenticated, unauthenticated }

/// Class representing the state of the user session.
class SessionState extends Equatable {
  final SessionStatus status;
  final AppUser? user;

  const SessionState({
    this.status = SessionStatus.unknown,
    this.user,
  });

  /// Factory constructor for unknown session state.
  const SessionState.unknown() : this();

  /// Factory constructor for authenticated session state.
  const SessionState.authenticated(AppUser user)
      : this(status: SessionStatus.authenticated, user: user);

  /// Factory constructor for unauthenticated session state.
  const SessionState.unauthenticated()
      : this(status: SessionStatus.unauthenticated);

  @override
  List<Object?> get props => [status, user];
}
