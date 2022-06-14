part of 'marketplace_bloc.dart';

enum MarketPlaceStatus { initial, success, failure }

class MarketPlaceState extends Equatable {
  final List<MarketPlaceDataResponse>? marketplace;
  final MarketPlaceStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const MarketPlaceState({
    this.marketplace,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  MarketPlaceState copyWith({
    MarketPlaceStatus? status,
    List<MarketPlaceDataResponse>? marketplace,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return MarketPlaceState(
        marketplace: marketplace ?? this.marketplace,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, marketplace, hasReachedMax, pageNo];
}
