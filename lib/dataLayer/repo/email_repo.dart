import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/email_detail_response.dart';
import 'package:mero_bolee_final/dataLayer/response/email_response.dart';

abstract class EmailRepo {
  Future<DetailEmailResponse> getDetailEmail(int emailId);
  Future<EmailResponse> getInbox();
  Future<EmailResponse> getOutbox(int pageNumber);
  Future<EmailResponse> getDraft(int pageNumber);
}

class RealEmailRepo implements EmailRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<DetailEmailResponse> getDetailEmail(int emailId) {
    // TODO: implement getDetailEmail
    throw UnimplementedError();
  }

  @override
  Future<EmailResponse> getDraft(int pageNumber) {
    return _dataProvider.getDraft(pageNumber);
  }

  @override
  Future<EmailResponse> getInbox() {
    // TODO: implement getInbox
    throw UnimplementedError();
  }

  @override
  Future<EmailResponse> getOutbox(int pageNumber) {
    return _dataProvider.getOutbox(pageNumber);
  }
}
