part of 'draft_bloc.dart';

abstract class DraftEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllDraft extends DraftEvent {
  GetAllDraft();
  @override
  List<Object?> get props => [];
}
