import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mero_bolee_final/dataLayer/repo/dropdown_item_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/province_response.dart';
part 'province_event.dart';
part 'province_state.dart';

class ProvinceBloc extends Bloc<ProvinceEvent, ProvinceState> {
  final DropDownItemRepo provinceRepo;
  ProvinceBloc(this.provinceRepo) : super(ProvinceInitial()) {
    on<ProvinceEvent>((event, emit) {});
    on<GetProvince>((event, emit) async {
      emit(const ProvinceLoading());
      try {
        final countryResponse = await provinceRepo.getProvince();
        if (countryResponse.data!.isNotEmpty) {
          emit(ProvinceLoaded(countryResponse));
        } else {
          emit(const ProvinceError("Something wrong!!"));
        }
      } catch (e) {
        emit(ProvinceError(e.toString()));
      }
    });
  }
}
