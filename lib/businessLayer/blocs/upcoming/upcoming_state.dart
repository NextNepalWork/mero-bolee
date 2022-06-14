part of 'upcoming_bloc.dart';

enum UpcomingStatus { initial, success, failure }

class UpcomingState extends Equatable {
  final List<MarketPlaceDataResponse>? upcoming;
  final UpcomingStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const UpcomingState({
    this.upcoming,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  UpcomingState copyWith({
    UpcomingStatus? status,
    List<MarketPlaceDataResponse>? upcoming,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return UpcomingState(
        upcoming: upcoming ?? this.upcoming,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, upcoming, hasReachedMax, pageNo];
}
