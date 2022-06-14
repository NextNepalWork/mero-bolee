import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/email_repo.dart';

import 'package:mero_bolee_final/dataLayer/response/email_response.dart';
part 'outbox_event.dart';
part 'outbox_state.dart';

class OutboxBloc extends Bloc<OutboxEvent, OutboxState> {
  final EmailRepo _emailRepo;
  OutboxBloc(this._emailRepo)
      : super(const OutboxState(
            status: OutboxStatus.initial,
            hasReachedMax: false,
            pageNo: 1,
            outboxItems: [])) {
    on<GetAllOutbox>((event, emit) async {
      emit(await _mapOutboxFetchedToState(state));
    });
  }
  Future<OutboxState> _mapOutboxFetchedToState(
    OutboxState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }
    try {
      if (state.status == OutboxStatus.initial) {
        final outbox = await _fetchOutbox(state.pageNo!);
        return state.copyWith(
            status: OutboxStatus.success,
            outboxItems: outbox,
            hasReachedMax: false);
      }
      final outbox = await _fetchOutbox(
        state.pageNo! + 1,
      );
      return outbox.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: OutboxStatus.success,
              outboxItems: List.of(state.outboxItems!)..addAll(outbox),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: OutboxStatus.failure);
    }
  }

  Future<List<EmailDataResponse>> _fetchOutbox([int pageNumber = 1]) async {
    final response = await _emailRepo.getOutbox(pageNumber);
    if (response.data!.isNotEmpty) {
      return response.data!;
    } else {
      return [];
    }
  }
}
