import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
part 'bidder_upcoming_state.dart';
part 'bidder_upcoming_event.dart';

class BidderUpcomingBloc
    extends Bloc<BidderUpcomingEvent, BidderUpcomingState> {
  final MarketPlaceRepo _marketPlaceRepo;

  BidderUpcomingBloc(this._marketPlaceRepo)
      : super(const BidderUpcomingState(
            status: BidderUpcomingStatus.initial,
            hasReachedMax: false,
            upcoming: [],
            pageNo: 1)) {
    on<GetBidderUpcomingBids>((event, emit) async {
      emit(await _mapUpcomingFetchedToState(state));
    });
  }
  Future<BidderUpcomingState> _mapUpcomingFetchedToState(
    BidderUpcomingState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == BidderUpcomingStatus.initial) {
        final upcomingList = await _fetchUpcomingList(state.pageNo!);
        return state.copyWith(
            status: BidderUpcomingStatus.success,
            upcoming: upcomingList,
            hasReachedMax: false);
      }
      final marketplaceList = await _fetchUpcomingList(state.pageNo! + 1);
      return marketplaceList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: BidderUpcomingStatus.success,
              upcoming: List.of(state.upcoming!)..addAll(marketplaceList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: BidderUpcomingStatus.failure);
    }
  }

  Future<List<MarketPlaceDataResponse>> _fetchUpcomingList(
      [int pageNumber = 1]) async {
    try {
      final response = await _marketPlaceRepo.getUpcomingBids(pageNumber);
      if (response.data!.isNotEmpty) {
        return response.data!;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
