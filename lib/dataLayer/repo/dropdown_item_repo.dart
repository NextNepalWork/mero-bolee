import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/country_response.dart';
import 'package:mero_bolee_final/dataLayer/response/province_response.dart';

abstract class DropDownItemRepo {
  Future<CountryResponse> getCountry();
  Future<ProvinceResponse> getProvince();
}

class RealDropDownItemRepo implements DropDownItemRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<CountryResponse> getCountry() {
    return _dataProvider.getCountry();
  }

  @override
  Future<ProvinceResponse> getProvince() {
    return _dataProvider.getProvince();
  }
}
