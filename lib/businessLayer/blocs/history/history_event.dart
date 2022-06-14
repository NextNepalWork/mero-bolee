part of 'history_bloc.dart';

abstract class HistoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllHistory extends HistoryEvent {
  GetAllHistory();
  @override
  List<Object?> get props => [];
}
