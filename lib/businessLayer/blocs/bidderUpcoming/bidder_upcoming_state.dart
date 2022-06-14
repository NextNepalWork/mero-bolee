part of 'bidder_upcoming_bloc.dart';

enum BidderUpcomingStatus { initial, success, failure }

class BidderUpcomingState extends Equatable {
  final List<MarketPlaceDataResponse>? upcoming;
  final BidderUpcomingStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const BidderUpcomingState({
    this.upcoming,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  BidderUpcomingState copyWith({
    BidderUpcomingStatus? status,
    List<MarketPlaceDataResponse>? upcoming,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return BidderUpcomingState(
        upcoming: upcoming ?? this.upcoming,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, upcoming, hasReachedMax, pageNo];
}
