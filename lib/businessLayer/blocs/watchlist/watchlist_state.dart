part of 'watchlist_bloc.dart';

enum WatchListStatus { initial, success, failure }

class WatchListState extends Equatable {
  final List<MarketPlaceDataResponse>? watchList;
  final WatchListStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const WatchListState({
    this.watchList,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  WatchListState copyWith({
    WatchListStatus? status,
    List<MarketPlaceDataResponse>? watchList,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return WatchListState(
        watchList: watchList ?? this.watchList,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, watchList, hasReachedMax, pageNo];
}
