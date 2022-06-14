import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/history_response.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';

abstract class HistoryRepo {
  Future<HistoryResponse> getHistory(int pageNumber);
  Future<MarketPlaceResponse> getBidderHistory(int pageNumber);
}

class RealHistoryRepo implements HistoryRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<HistoryResponse> getHistory(int pageNumber) {
    return _dataProvider.getHistory(pageNumber);
  }

  @override
  Future<MarketPlaceResponse> getBidderHistory(int pageNumber) {
    return _dataProvider.getBidderHistory(pageNumber);
  }
}
