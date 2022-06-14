part of 'bidder_history_bloc.dart';

abstract class BidderHistoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllBidderHistory extends BidderHistoryEvent {
  GetAllBidderHistory();
  @override
  List<Object?> get props => [];
}
