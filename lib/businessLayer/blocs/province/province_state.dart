part of 'province_bloc.dart';

abstract class ProvinceState extends Equatable {
  const ProvinceState();

  @override
  List<Object?> get props => [];
}

class ProvinceInitial extends ProvinceState {}

class ProvinceLoading extends ProvinceState {
  const ProvinceLoading();

  @override
  List<Object> get props => [];
}

class ProvinceLoaded extends ProvinceState {
  final ProvinceResponse response;

  const ProvinceLoaded(this.response);

  @override
  List<Object> get props => [response];
}

class ProvinceError extends ProvinceState {
  final String error;

  const ProvinceError(this.error);

  @override
  List<Object> get props => [error];
}
