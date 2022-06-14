part of 'email_detail_bloc.dart';

abstract class EmailDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EmailDetailInitial extends EmailDetailState {}

class EmailDetailLoading extends EmailDetailState {
  EmailDetailLoading();
  @override
  List<Object?> get props => [];
}

class EmailDetailLoaded extends EmailDetailState {
  // final DetailEmailResponse response;
  // EmailDetailLoaded(this.response);
  // @override
  // List<Object?> get props => [response];
}

class EmailDetailError extends EmailDetailState {
  final String errorMessage;
  EmailDetailError(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}
