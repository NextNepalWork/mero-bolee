// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryResponse _$HistoryResponseFromJson(Map<String, dynamic> json) =>
    HistoryResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) => HistoryDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HistoryResponseToJson(HistoryResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

HistoryDataResponse _$HistoryDataResponseFromJson(Map<String, dynamic> json) =>
    HistoryDataResponse(
      (json['amount'] as num?)?.toDouble(),
      json['bidDate'] == null
          ? null
          : DateTime.parse(json['bidDate'] as String),
      json['bidId'] as int?,
      json['bidStatus'] as String?,
      json['companyId'] as int?,
      json['companyName'] as String?,
      json['isWinner'] as bool?,
      json['paymentReferenceCode'] as String?,
      json['tenderCategory'] as String?,
      json['tenderCode'] as String?,
      json['tenderId'] as int?,
      json['tenderLiveDate'] == null
          ? null
          : DateTime.parse(json['tenderLiveDate'] as String),
      json['tenderTitle'] as String?,
      json['userId'] as int?,
      json['userName'] as String?,
    );

Map<String, dynamic> _$HistoryDataResponseToJson(
        HistoryDataResponse instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'bidDate': instance.bidDate?.toIso8601String(),
      'bidId': instance.bidId,
      'bidStatus': instance.bidStatus,
      'companyId': instance.companyId,
      'companyName': instance.companyName,
      'isWinner': instance.isWinner,
      'paymentReferenceCode': instance.paymentReferenceCode,
      'tenderCategory': instance.tenderCategory,
      'tenderCode': instance.tenderCode,
      'tenderId': instance.tenderId,
      'tenderLiveDate': instance.tenderLiveDate?.toIso8601String(),
      'tenderTitle': instance.tenderTitle,
      'userId': instance.userId,
      'userName': instance.userName,
    };
