part of 'history_bloc.dart';

enum HistoryStatus { initial, success, failure }

class HistoryState extends Equatable {
  final List<HistoryDataResponse>? history;
  final HistoryStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const HistoryState({
    this.history,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  HistoryState copyWith({
    HistoryStatus? status,
    List<HistoryDataResponse>? history,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return HistoryState(
        history: history ?? this.history,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, history, hasReachedMax, pageNo];
}
