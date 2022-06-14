import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
part 'marketplace_state.dart';
part 'marketplace_event.dart';

class MarketPlaceBloc extends Bloc<MarketPlaceEvent, MarketPlaceState> {
  final MarketPlaceRepo _marketPlaceRepo;

  MarketPlaceBloc(this._marketPlaceRepo)
      : super(const MarketPlaceState(
            status: MarketPlaceStatus.initial,
            hasReachedMax: false,
            marketplace: [],
            pageNo: 1)) {
    on<GetMarketPlace>((event, emit) async {
      emit(await _mapDocumentFetchedToState(state));
    });
  }
  Future<MarketPlaceState> _mapDocumentFetchedToState(
    MarketPlaceState state,
  ) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == MarketPlaceStatus.initial) {
        final marketplaceList = await _fetchMarketplaceList(state.pageNo!);
        return state.copyWith(
            status: MarketPlaceStatus.success,
            marketplace: marketplaceList,
            hasReachedMax: false);
      }
      final marketplaceList = await _fetchMarketplaceList(state.pageNo! + 1);
      return marketplaceList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: MarketPlaceStatus.success,
              marketplace: List.of(state.marketplace!)..addAll(marketplaceList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: MarketPlaceStatus.failure);
    }
  }

  Future<List<MarketPlaceDataResponse>> _fetchMarketplaceList(
      [int pageNumber = 1]) async {
    try {
      final response = await _marketPlaceRepo.getMarketPlaceData(pageNumber);
      if (response.data!.isNotEmpty) {
        return response.data!;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
