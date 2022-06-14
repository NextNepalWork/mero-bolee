part of 'draft_bloc.dart';

enum DraftStatus { initial, success, failure }

class DraftState extends Equatable {
  final List<EmailDataResponse>? draftItems;
  final DraftStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const DraftState({
    this.draftItems,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  DraftState copyWith({
    final List<EmailDataResponse>? draftItems,
    final DraftStatus? status,
    final bool? hasReachedMax,
    final int? pageNo,
  }) {
    return DraftState(
        draftItems: draftItems ?? this.draftItems,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [draftItems, status, hasReachedMax, pageNo];
}
