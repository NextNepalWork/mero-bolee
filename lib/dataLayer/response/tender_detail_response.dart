import 'package:json_annotation/json_annotation.dart';
part 'tender_detail_response.g.dart';

@JsonSerializable()
class TenderDetailResponse {
  TenderDataDetailResponse? data;
  String? message;
  String? statusCode;
  TenderDetailResponse(
    this.data,
    this.message,
    this.statusCode,
  );
  factory TenderDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$TenderDetailResponseFromJson(json);
}

@JsonSerializable()
class TenderDataDetailResponse {
  String? additionalRequest;
  String? cancelRemarks;
  int? categoryId;
  String? categoryName;
  int? companyId;
  String? companyName;
  DateTime? createdDate;
  DateTime? dateCreated;
  DateTime? dateOfExecution;
  String? eligibilityCriteria;
  List<ExtraDocuments>? extraDocuments;
  DateTime? liveEndDate;
  DateTime? liveStartDate;
  String? location;
  num? maxQuotation;
  String? performanceRequest;
  num? price;
  String? product;
  String? qualityRequest;
  DateTime? registrationTill;
  String? size;
  String? status;
  int? statusId;
  String? tenderCode;
  int? tenderId;
  int? tenderLiveInterval;
  List<TenderMaterials>? tenderMaterials;
  String? tenderTitle;
  TenderDataDetailResponse(
    this.additionalRequest,
    this.cancelRemarks,
    this.categoryId,
    this.categoryName,
    this.companyId,
    this.companyName,
    this.createdDate,
    this.dateCreated,
    this.dateOfExecution,
    this.eligibilityCriteria,
    this.extraDocuments,
    this.liveEndDate,
    this.liveStartDate,
    this.location,
    this.maxQuotation,
    this.performanceRequest,
    this.price,
    this.product,
    this.qualityRequest,
    this.registrationTill,
    this.size,
    this.status,
    this.statusId,
    this.tenderCode,
    this.tenderId,
    this.tenderLiveInterval,
    this.tenderMaterials,
    this.tenderTitle,
  );
  factory TenderDataDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$TenderDataDetailResponseFromJson(json);
}

@JsonSerializable()
class ExtraDocuments {
  String? docPath;
  String? docTitle;
  int? id;
  ExtraDocuments(
    this.docPath,
    this.docTitle,
    this.id,
  );
  factory ExtraDocuments.fromJson(Map<String, dynamic> json) =>
      _$ExtraDocumentsFromJson(json);
}

@JsonSerializable()
class TenderMaterials {
  int? id;
  String? materialName;
  int? quantity;
  String? units;
  TenderMaterials(
    this.id,
    this.materialName,
    this.quantity,
    this.units,
  );
  factory TenderMaterials.fromJson(Map<String, dynamic> json) =>
      _$TenderMaterialsFromJson(json);
}
