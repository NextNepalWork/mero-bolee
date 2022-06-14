part of 'tender_detail_bloc.dart';

abstract class TenderDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TenderDetailInitial extends TenderDetailState {}

class TenderDetailLoading extends TenderDetailState {
  TenderDetailLoading();
  @override
  List<Object?> get props => [];
}

class TenderDetailLoaded extends TenderDetailState {
  final TenderDetailResponse response;
  TenderDetailLoaded(this.response);
  @override
  List<Object?> get props => [response];
}

class TenderDetailError extends TenderDetailState {
  final String error;
  TenderDetailError(this.error);
  @override
  List<Object?> get props => [error];
}
