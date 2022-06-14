import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/profile_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/profile_response.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepo _profileRepo;
  ProfileBloc(this._profileRepo) : super(ProfileInitial()) {
    on<GetProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final response = await _profileRepo.getProfile();
        if (response.statusCode == "200") {
          emit(ProfileLoaded(response));
        } else {
          emit(ProfileError("Something wrong"));
        }
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });
  }
}
