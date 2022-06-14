part of 'bidder_history_bloc.dart';

enum BidderHistoryStatus { initial, success, failure }

class BidderHistoryState extends Equatable {
  final List<MarketPlaceDataResponse>? history;
  final BidderHistoryStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const BidderHistoryState({
    this.history,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  BidderHistoryState copyWith({
    BidderHistoryStatus? status,
    List<MarketPlaceDataResponse>? history,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return BidderHistoryState(
        history: history ?? this.history,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, history, hasReachedMax, pageNo];
}
