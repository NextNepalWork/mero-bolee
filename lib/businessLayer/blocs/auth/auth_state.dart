part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {
  AuthLoading();
  @override
  List<Object?> get props => [];
}

class Authenticated extends AuthState {
  final AuthResponse authResponse;
  Authenticated(this.authResponse);
  @override
  List<Object?> get props => [authResponse];
}

class Registered extends AuthState {
  final RegisterResponse authResponse;
  Registered(this.authResponse);
  @override
  List<Object?> get props => [authResponse];
}

class UnAuthenticated extends AuthState {
  final String message;
  UnAuthenticated(this.message);

  @override
  List<Object> get props => [message];
}

class ValidateState extends AuthState {}

class AuthFailed extends AuthState {
  final String message;

  AuthFailed(this.message);

  @override
  List<Object> get props => [message];
}
