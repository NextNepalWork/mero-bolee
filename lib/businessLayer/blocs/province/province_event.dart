part of 'province_bloc.dart';

abstract class ProvinceEvent extends Equatable {
  const ProvinceEvent();
}

class GetProvince extends ProvinceEvent {
  const GetProvince();

  @override
  List<Object> get props => [];
}
