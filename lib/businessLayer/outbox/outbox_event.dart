part of 'outbox_bloc.dart';

abstract class OutboxEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllOutbox extends OutboxEvent {
  GetAllOutbox();
  @override
  List<Object?> get props => [];
}
