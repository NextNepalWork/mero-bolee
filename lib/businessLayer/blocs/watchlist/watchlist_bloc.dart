import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
part 'watchlist_state.dart';
part 'watchlist_event.dart';

class WatchListBloc extends Bloc<WatchListEvent, WatchListState> {
  final MarketPlaceRepo _marketPlaceRepo;
  String totalCount = '0';

  WatchListBloc(this._marketPlaceRepo)
      : super(const WatchListState(
            status: WatchListStatus.initial,
            hasReachedMax: false,
            watchList: [],
            pageNo: 1)) {
    on<GetWatchList>((event, emit) async {
      emit(await _mapWatchListFetchedToState(state));
    });
  }
  Future<WatchListState> _mapWatchListFetchedToState(
    WatchListState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == WatchListStatus.initial) {
        final upcomingList = await _fetchWatchListList(state.pageNo!);
        return state.copyWith(
            status: WatchListStatus.success,
            watchList: upcomingList,
            hasReachedMax: false);
      }
      final marketplaceList = await _fetchWatchListList(state.pageNo! + 1);
      return marketplaceList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: WatchListStatus.success,
              watchList: List.of(state.watchList!)..addAll(marketplaceList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: WatchListStatus.failure);
    }
  }

  Future<List<MarketPlaceDataResponse>> _fetchWatchListList(
      [int pageNumber = 1]) async {
    try {
      final response = await _marketPlaceRepo.getWatchList(pageNumber);
      totalCount = response.totalCount.toString();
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
