import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/tender_detail_response.dart';

abstract class TenderRepo {
  Future<TenderDetailResponse> getTenderDetails(int tenderId);
}

class RealTenderRepo implements TenderRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<TenderDetailResponse> getTenderDetails(int tenderId) {
    return _dataProvider.getTenderDetails(tenderId);
  }
}
