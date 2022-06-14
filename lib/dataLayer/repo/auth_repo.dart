import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/model/signup_model.dart';
import 'package:mero_bolee_final/dataLayer/response/auth_response.dart';
import 'package:mero_bolee_final/dataLayer/response/register_response.dart';

abstract class AuthRepo {
  Future<AuthResponse> performLogin(String email, String password);
  Future<AuthResponse> performBidderLogin(String email, String password);
  Future<RegisterResponse> performBidderSignUp(SignUpModel model);
}

class RealAuthRepo implements AuthRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<AuthResponse> performLogin(String email, String password) {
    return _dataProvider.performLogin(email, password);
  }

  @override
  Future<AuthResponse> performBidderLogin(String email, String password) {
    return _dataProvider.performBidderLogin(email, password);
  }

  @override
  Future<RegisterResponse> performBidderSignUp(SignUpModel model) {
    return _dataProvider.performBidderSignUp(model);
  }
}
