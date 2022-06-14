import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/email_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/email_response.dart';
part 'draft_event.dart';
part 'draft_state.dart';

class DraftBloc extends Bloc<DraftEvent, DraftState> {
  final EmailRepo _emailRepo;
  DraftBloc(this._emailRepo)
      : super(const DraftState(
            status: DraftStatus.initial,
            hasReachedMax: false,
            pageNo: 1,
            draftItems: [])) {
    on<GetAllDraft>((event, emit) async {
      emit(await _mapDraftFetchedToState(
        state,
      ));
    });
  }
  Future<DraftState> _mapDraftFetchedToState(
    DraftState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }
    try {
      if (state.status == DraftStatus.initial) {
        final draft = await _fetchDraft(
          state.pageNo!,
        );
        return state.copyWith(
            status: DraftStatus.success,
            draftItems: draft,
            hasReachedMax: false);
      }
      final draft = await _fetchDraft(
        state.pageNo! + 1,
      );
      return draft.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: DraftStatus.success,
              draftItems: List.of(state.draftItems!)..addAll(draft),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: DraftStatus.failure);
    }
  }

  Future<List<EmailDataResponse>> _fetchDraft([int pageNumber = 1]) async {
    final response = await _emailRepo.getDraft(pageNumber);
    if (response.data!.isNotEmpty) {
      return response.data!;
    } else {
      return [];
    }
  }
}
