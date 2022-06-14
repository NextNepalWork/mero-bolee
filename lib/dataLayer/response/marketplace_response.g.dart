// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketplace_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketPlaceResponse _$MarketPlaceResponseFromJson(Map<String, dynamic> json) =>
    MarketPlaceResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) =>
              MarketPlaceDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['pageNumber'] as int?,
      json['pageSize'] as int?,
      json['totalCount'] as int?,
    );

Map<String, dynamic> _$MarketPlaceResponseToJson(
        MarketPlaceResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'pageNumber': instance.pageNumber,
      'pageSize': instance.pageSize,
      'totalCount': instance.totalCount,
    };

MarketPlaceDataResponse _$MarketPlaceDataResponseFromJson(
        Map<String, dynamic> json) =>
    MarketPlaceDataResponse(
      json['categoryId'] as int?,
      json['categoryName'] as String?,
      json['companyId'] as int?,
      json['companyName'] as String?,
      json['dateCreated'] == null
          ? null
          : DateTime.parse(json['dateCreated'] as String),
      json['dateOfExecution'] == null
          ? null
          : DateTime.parse(json['dateOfExecution'] as String),
      json['liveEndDate'] == null
          ? null
          : DateTime.parse(json['liveEndDate'] as String),
      json['liveStartDate'] == null
          ? null
          : DateTime.parse(json['liveStartDate'] as String),
      json['location'] as String?,
      json['price'] as num?,
      json['product'] as String?,
      json['registrationTill'] == null
          ? null
          : DateTime.parse(json['registrationTill'] as String),
      json['size'] as String?,
      json['status'] as String?,
      json['statusId'] as int?,
      json['tenderCode'] as String?,
      json['tenderId'] as int?,
      json['tenderTitle'] as String?,
    );

Map<String, dynamic> _$MarketPlaceDataResponseToJson(
        MarketPlaceDataResponse instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'companyId': instance.companyId,
      'companyName': instance.companyName,
      'dateCreated': instance.dateCreated?.toIso8601String(),
      'dateOfExecution': instance.dateOfExecution?.toIso8601String(),
      'liveEndDate': instance.liveEndDate?.toIso8601String(),
      'liveStartDate': instance.liveStartDate?.toIso8601String(),
      'location': instance.location,
      'price': instance.price,
      'product': instance.product,
      'registrationTill': instance.registrationTill?.toIso8601String(),
      'size': instance.size,
      'status': instance.status,
      'statusId': instance.statusId,
      'tenderCode': instance.tenderCode,
      'tenderId': instance.tenderId,
      'tenderTitle': instance.tenderTitle,
    };
