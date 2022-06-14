part of 'outbox_bloc.dart';

enum OutboxStatus { initial, success, failure }

class OutboxState extends Equatable {
  final List<EmailDataResponse>? outboxItems;
  final OutboxStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const OutboxState({
    this.outboxItems,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  OutboxState copyWith({
    final List<EmailDataResponse>? outboxItems,
    final OutboxStatus? status,
    final bool? hasReachedMax,
    final int? pageNo,
  }) {
    return OutboxState(
        outboxItems: outboxItems ?? this.outboxItems,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [outboxItems, status, hasReachedMax, pageNo];
}
