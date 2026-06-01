part of 'auth_bloc.dart';

/// Abstract class representing all authentication events.
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

/// Event triggered when a user requests to log in.
class LoginRequested extends AuthEvent {
  final BuildContext context;
  final String email;
  final String password;

  const LoginRequested({
    required this.context,
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [context, email, password];
}

/// Event triggered when a user requests to sign up.
class SignUpRequested extends AuthEvent {
  final BuildContext context;
  final String name;
  final String email;
  final String password;
  final String phone;

  const SignUpRequested({
    required this.context,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
  });

  @override
  List<Object> get props => [context, name, email, password, phone];
}

/// Event triggered when a user requests to reset their password.
class ForgotPasswordRequested extends AuthEvent {
  final BuildContext context;
  final String email;

  const ForgotPasswordRequested({
    required this.context,
    required this.email,
  });

  @override
  List<Object> get props => [context, email];
}
