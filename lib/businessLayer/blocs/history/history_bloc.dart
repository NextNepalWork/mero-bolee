import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/history_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/history_response.dart';
part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final HistoryRepo _historyRepo;

  HistoryBloc(this._historyRepo)
      : super(const HistoryState(
            status: HistoryStatus.initial,
            hasReachedMax: false,
            history: [],
            pageNo: 1)) {
    on<GetAllHistory>((event, emit) async {
      emit(await _mapDocumentFetchedToState(state));
    });
  }
  Future<HistoryState> _mapDocumentFetchedToState(HistoryState state) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == HistoryStatus.initial) {
        final historyList = await _fetchDocumentList(state.pageNo!);
        return state.copyWith(
            status: HistoryStatus.success,
            history: historyList,
            hasReachedMax: false);
      }
      final historyList = await _fetchDocumentList(state.pageNo! + 1);
      return historyList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: HistoryStatus.success,
              history: List.of(state.history!)..addAll(historyList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: HistoryStatus.failure);
    }
  }

  Future<List<HistoryDataResponse>> _fetchDocumentList(
      [int pageNumber = 1]) async {
    try {
      final response = await _historyRepo.getHistory(pageNumber);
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
