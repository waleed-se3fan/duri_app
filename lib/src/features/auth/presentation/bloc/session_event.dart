part of 'session_bloc.dart';

/// Abstract class representing all user session events.
abstract class SessionEvent extends Equatable {
  const SessionEvent();

  @override
  List<Object?> get props => [];
}

/// Event triggered to check the current session auth state.
class SessionCheckRequested extends SessionEvent {
  const SessionCheckRequested();
}

/// Event triggered when the current session's user status changes.
class SessionUserChanged extends SessionEvent {
  final AppUser? user;

  const SessionUserChanged(this.user);

  @override
  List<Object?> get props => [user];
}

/// Event triggered when the user requests to log out.
class SessionLogoutRequested extends SessionEvent {
  const SessionLogoutRequested();
}
