import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';

abstract class MarketPlaceRepo {
  Future<MarketPlaceResponse> getWatchList(int pageNumber);
  Future<MarketPlaceResponse> getMarketPlaceData(int pageNumber);
  Future<MarketPlaceResponse> getUpcomingBids(int pageNumber);
}

class RealMarketPlaceRepo implements MarketPlaceRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<MarketPlaceResponse> getMarketPlaceData(int pageNumber) {
    return _dataProvider.getMarketPlace(pageNumber);
  }

  @override
  Future<MarketPlaceResponse> getUpcomingBids(int pageNumber) {
    return _dataProvider.getUpcomingBids(pageNumber);
  }

  @override
  Future<MarketPlaceResponse> getWatchList(int pageNumber) {
    return _dataProvider.getWatchList(pageNumber);
  }
}
