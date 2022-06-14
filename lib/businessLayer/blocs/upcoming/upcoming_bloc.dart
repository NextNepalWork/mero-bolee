import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
part 'upcoming_state.dart';
part 'upcoming_event.dart';

class UpcomingBloc extends Bloc<UpcomingEvent, UpcomingState> {
  final MarketPlaceRepo _marketPlaceRepo;

  UpcomingBloc(this._marketPlaceRepo)
      : super(const UpcomingState(
            status: UpcomingStatus.initial,
            hasReachedMax: false,
            upcoming: [],
            pageNo: 1)) {
    on<GetUpcomingBids>((event, emit) async {
      emit(await _mapUpcomingFetchedToState(state));
    });
  }
  Future<UpcomingState> _mapUpcomingFetchedToState(
    UpcomingState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == UpcomingStatus.initial) {
        final upcomingList = await _fetchUpcomingList(state.pageNo!);
        return state.copyWith(
            status: UpcomingStatus.success,
            upcoming: upcomingList,
            hasReachedMax: false);
      }
      final marketplaceList = await _fetchUpcomingList(state.pageNo! + 1);
      return marketplaceList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: UpcomingStatus.success,
              upcoming: List.of(state.upcoming!)..addAll(marketplaceList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: UpcomingStatus.failure);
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
