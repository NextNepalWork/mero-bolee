import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/model/signup_model.dart';
import 'package:mero_bolee_final/dataLayer/repo/auth_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/auth_response.dart';
import 'package:mero_bolee_final/dataLayer/response/register_response.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepo _authRepo;
  AuthBloc(this._authRepo) : super(AuthInitial()) {
    on<PerformLogin>((event, emit) async {
      emit(AuthLoading());
      try {
        final response =
            await _authRepo.performLogin(event.email, event.password);

        if (response.jwtToken != null) {
          emit(Authenticated(response));
        } else {
          emit(UnAuthenticated("wrong"));
        }
      } catch (e) {
        emit(AuthFailed("failed"));
      }
    });
    on<PerformBidderLogin>((event, emit) async {
      emit(AuthLoading());
      try {
        final response =
            await _authRepo.performBidderLogin(event.email, event.password);

        if (response.jwtToken != null) {
          emit(Authenticated(response));
        } else {
          emit(UnAuthenticated("wrong"));
        }
      } catch (e) {
        emit(AuthFailed("failed"));
      }
    });
    on<PerformBidderSignUp>((event, emit) async {
      emit(AuthLoading());
      try {
        final response = await _authRepo.performBidderSignUp(event.model);

        if (response.message == "200") {
          emit(Registered(response));
        } else {
          emit(UnAuthenticated("wrong"));
        }
      } catch (e) {
        emit(AuthFailed("failed"));
      }
    });
  }
}
