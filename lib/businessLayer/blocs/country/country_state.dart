part of 'country_bloc.dart';

abstract class CountryState extends Equatable {
  const CountryState();

  @override
  List<Object?> get props => [];
}

class CountryInitial extends CountryState {}

class CountryLoading extends CountryState {
  const CountryLoading();

  @override
  List<Object> get props => [];
}

class CountryLoaded extends CountryState {
  final CountryResponse country;

  const CountryLoaded(this.country);

  @override
  List<Object> get props => [country];
}

class CountryError extends CountryState {
  final String error;

  const CountryError(this.error);

  @override
  List<Object> get props => [error];
}
