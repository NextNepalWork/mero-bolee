import 'package:mero_bolee_final/dataLayer/dataProviders/data_providers.dart';
import 'package:mero_bolee_final/dataLayer/response/document_response.dart';

abstract class DocumentRepo {
  Future<DocumentResponse> getDocuments(String companyId);
  Future<DocumentResponse> getBidderDocuments();
}

class RealDocumentRepo implements DocumentRepo {
  final DataProvider _dataProvider = DataProvider();
  @override
  Future<DocumentResponse> getDocuments(String companyId) {
    return _dataProvider.getDocuments(companyId);
  }

  @override
  Future<DocumentResponse> getBidderDocuments() {
    // TODO: implement getBidderDocuments
    throw UnimplementedError();
  }
}
