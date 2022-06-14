import 'package:json_annotation/json_annotation.dart';
part 'history_response.g.dart';

@JsonSerializable()
class HistoryResponse {
  List<HistoryDataResponse>? data;

  HistoryResponse(this.data);
  factory HistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$HistoryResponseFromJson(json);
}

@JsonSerializable()
class HistoryDataResponse {
  double? amount;
  DateTime? bidDate;
  int? bidId;
  String? bidStatus;
  int? companyId;
  String? companyName;
  bool? isWinner;
  String? paymentReferenceCode;
  String? tenderCategory;
  String? tenderCode;
  int? tenderId;
  DateTime? tenderLiveDate;
  String? tenderTitle;
  int? userId;
  String? userName;
  HistoryDataResponse(
    this.amount,
    this.bidDate,
    this.bidId,
    this.bidStatus,
    this.companyId,
    this.companyName,
    this.isWinner,
    this.paymentReferenceCode,
    this.tenderCategory,
    this.tenderCode,
    this.tenderId,
    this.tenderLiveDate,
    this.tenderTitle,
    this.userId,
    this.userName,
  );
  factory HistoryDataResponse.fromJson(Map<String, dynamic> json) =>
      _$HistoryDataResponseFromJson(json);
}
