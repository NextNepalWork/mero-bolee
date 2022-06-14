part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PerformLogin extends AuthEvent {
  final String email;
  final String password;
  PerformLogin(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

class PerformBidderLogin extends AuthEvent {
  final String email;
  final String password;
  PerformBidderLogin(this.email, this.password);
  @override
  List<Object?> get props => [email, password];
}

class PerformBidderSignUp extends AuthEvent {
  final SignUpModel model;
  PerformBidderSignUp(this.model);
  @override
  List<Object?> get props => [model];
}
