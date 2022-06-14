import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/email_repo.dart';

part 'email_detail_event.dart';
part 'email_detail_state.dart';

class DetailBloc extends Bloc<EmailDetailEvent, EmailDetailState> {
  final EmailRepo _emailRepo;
  DetailBloc(this._emailRepo) : super(EmailDetailInitial()) {
    //   on<GetEmailDetail>((event, emit) async {
    //   //   try {
    //   //     //final response = await _inboxRepo.fetchEmailDetail(event.emailId);
    //   //     if (response.statusCode == 200.toString()) {
    //   //       emit(EmailDetailLoaded(response));
    //   //     } else {
    //   //       emit(EmailDetailError(response.message.toString()));
    //   //     }
    //   //   } catch (e) {
    //   //     emit(EmailDetailError(e.toString()));
    //   //   }
    //   // });
    // }
  }
}
