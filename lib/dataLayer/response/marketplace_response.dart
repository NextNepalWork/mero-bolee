import 'package:json_annotation/json_annotation.dart';
part 'marketplace_response.g.dart';

@JsonSerializable()
class MarketPlaceResponse {
  List<MarketPlaceDataResponse>? data;
  int? pageNumber;
  int? pageSize;
  int? totalCount;
  MarketPlaceResponse(
    this.data,
    this.pageNumber,
    this.pageSize,
    this.totalCount,
  );
  factory MarketPlaceResponse.fromJson(Map<String, dynamic> json) =>
      _$MarketPlaceResponseFromJson(json);
}

@JsonSerializable()
class MarketPlaceDataResponse {
  int? categoryId;
  String? categoryName;
  int? companyId;
  String? companyName;
  DateTime? dateCreated;
  DateTime? dateOfExecution;
  DateTime? liveEndDate;
  DateTime? liveStartDate;
  String? location;
  num? price;
  String? product;
  DateTime? registrationTill;
  String? size;
  String? status;
  int? statusId;
  String? tenderCode;
  int? tenderId;
  String? tenderTitle;
  MarketPlaceDataResponse(
    this.categoryId,
    this.categoryName,
    this.companyId,
    this.companyName,
    this.dateCreated,
    this.dateOfExecution,
    this.liveEndDate,
    this.liveStartDate,
    this.location,
    this.price,
    this.product,
    this.registrationTill,
    this.size,
    this.status,
    this.statusId,
    this.tenderCode,
    this.tenderId,
    this.tenderTitle,
  );
  factory MarketPlaceDataResponse.fromJson(Map<String, dynamic> json) =>
      _$MarketPlaceDataResponseFromJson(json);
}
