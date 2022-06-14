import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/dropdown_item_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/country_response.dart';
part 'country_event.dart';
part 'country_state.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final DropDownItemRepo countryRepo;
  CountryBloc(this.countryRepo) : super(CountryInitial()) {
    on<CountryEvent>((event, emit) {});
    on<GetCountry>((event, emit) async {
      emit(const CountryLoading());
      try {
        final countryResponse = await countryRepo.getCountry();
        if (countryResponse.data!.isNotEmpty) {
          emit(CountryLoaded(countryResponse));
        } else {
          emit(const CountryError("Something wrong!!"));
        }
      } catch (e) {
        emit(CountryError(e.toString()));
      }
    });
  }
}
