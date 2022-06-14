part of 'watchlist_bloc.dart';

abstract class WatchListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetWatchList extends WatchListEvent {
  GetWatchList();
  @override
  List<Object?> get props => [];
}
