import 'package:json_annotation/json_annotation.dart';
part 'document_response.g.dart';

@JsonSerializable()
class DocumentResponse {
  List<DocumentDataResponse>? data;
  int? nextPage;
  int? pageNumber;
  int? pageSize;
  int? previousPage;
  int? totalCount;
  DocumentResponse(
    this.data,
    this.nextPage,
    this.pageNumber,
    this.pageSize,
    this.previousPage,
    this.totalCount,
  );
  factory DocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentResponseFromJson(json);
}

@JsonSerializable()
class DocumentDataResponse {
  int? documentId;
  String? documentPath;
  String? documentStatus;
  int? documentStatusId;
  String? documentType;
  int? documentTypeId;
  String? remarks;
  String? statusChangedBy;
  String? uploadedBy;
  DocumentDataResponse(
    this.documentId,
    this.documentPath,
    this.documentStatus,
    this.documentStatusId,
    this.documentType,
    this.documentTypeId,
    this.remarks,
    this.statusChangedBy,
    this.uploadedBy,
  );
  factory DocumentDataResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentDataResponseFromJson(json);
}
