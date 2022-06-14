import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/profile_response.dart';

abstract class ProfileRepo {
  Future<ProfileResponse> getProfile();
}

class RealProfileRepo implements ProfileRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<ProfileResponse> getProfile() {
    return _dataProvider.getProfile();
  }
}
