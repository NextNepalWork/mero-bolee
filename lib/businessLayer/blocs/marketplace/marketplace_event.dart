part of 'marketplace_bloc.dart';

abstract class MarketPlaceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetMarketPlace extends MarketPlaceEvent {
  GetMarketPlace();
  @override
  List<Object?> get props => [];
}
