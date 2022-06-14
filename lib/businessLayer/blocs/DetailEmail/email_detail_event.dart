part of 'email_detail_bloc.dart';

abstract class EmailDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetEmailDetail extends EmailDetailEvent {
  final int emailId;
  GetEmailDetail(this.emailId);
  @override
  List<Object?> get props => [];
}
