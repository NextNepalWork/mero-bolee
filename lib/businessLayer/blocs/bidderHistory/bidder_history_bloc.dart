import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/history_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
part 'bidder_history_event.dart';
part 'bidder_history_state.dart';

class BidderHistoryBloc extends Bloc<BidderHistoryEvent, BidderHistoryState> {
  final HistoryRepo _historyRepo;

  BidderHistoryBloc(this._historyRepo)
      : super(const BidderHistoryState(
            status: BidderHistoryStatus.initial,
            hasReachedMax: false,
            history: [],
            pageNo: 1)) {
    on<GetAllBidderHistory>((event, emit) async {
      emit(await _mapDocumentFetchedToState(state));
    });
  }
  Future<BidderHistoryState> _mapDocumentFetchedToState(
      BidderHistoryState state) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == BidderHistoryStatus.initial) {
        final historyList = await _fetchDocumentList(state.pageNo!);
        return state.copyWith(
            status: BidderHistoryStatus.success,
            history: historyList,
            hasReachedMax: false);
      }
      final historyList = await _fetchDocumentList(state.pageNo! + 1);
      return historyList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: BidderHistoryStatus.success,
              history: List.of(state.history!)..addAll(historyList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: BidderHistoryStatus.failure);
    }
  }

  Future<List<MarketPlaceDataResponse>> _fetchDocumentList(
      [int pageNumber = 1]) async {
    try {
      final response = await _historyRepo.getBidderHistory(pageNumber);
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
