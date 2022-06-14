import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/tender_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/tender_detail_response.dart';
part 'tender_detail_event.dart';
part 'tender_details_state.dart';

class TenderDetailBloc extends Bloc<TenderDetailEvent, TenderDetailState> {
  final TenderRepo _tenderRepo;
  TenderDetailBloc(this._tenderRepo) : super(TenderDetailInitial()) {
    on<TenderDetailEvent>((event, emit) {});
    on<GetTenderDetail>((event, emit) async {
      emit(TenderDetailLoading());
      try {
        final tenderDetailResponse =
            await _tenderRepo.getTenderDetails(event.tenderId);
        if (tenderDetailResponse.statusCode == '200') {
          emit(TenderDetailLoaded(tenderDetailResponse));
        } else {
          emit(TenderDetailError("Something wrong"));
        }
      } catch (e) {
        emit(TenderDetailError(e.toString()));
      }
    });
  }
}
