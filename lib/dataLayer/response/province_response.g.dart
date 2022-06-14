// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'province_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProvinceResponse _$ProvinceResponseFromJson(Map<String, dynamic> json) =>
    ProvinceResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) => ProvinceDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['totalCount'] as int?,
    );

Map<String, dynamic> _$ProvinceResponseToJson(ProvinceResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'totalCount': instance.totalCount,
    };

ProvinceDataResponse _$ProvinceDataResponseFromJson(
        Map<String, dynamic> json) =>
    ProvinceDataResponse(
      json['country'] as String?,
      json['countryId'] as int?,
      json['id'] as int?,
      json['province'] as String?,
    );

Map<String, dynamic> _$ProvinceDataResponseToJson(
        ProvinceDataResponse instance) =>
    <String, dynamic>{
      'country': instance.country,
      'countryId': instance.countryId,
      'id': instance.id,
      'province': instance.province,
    };
