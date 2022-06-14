part of 'country_bloc.dart';

abstract class CountryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetCountry extends CountryEvent {
  GetCountry();

  @override
  List<Object> get props => [];
}
