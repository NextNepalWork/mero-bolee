// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CountryResponse _$CountryResponseFromJson(Map<String, dynamic> json) =>
    CountryResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) => CountryDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['totalCount'] as int?,
    );

Map<String, dynamic> _$CountryResponseToJson(CountryResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'totalCount': instance.totalCount,
    };

CountryDataResponse _$CountryDataResponseFromJson(Map<String, dynamic> json) =>
    CountryDataResponse(
      json['abrre'] as String?,
      json['code'] as String?,
      json['country'] as String?,
      json['id'] as int?,
    );

Map<String, dynamic> _$CountryDataResponseToJson(
        CountryDataResponse instance) =>
    <String, dynamic>{
      'abrre': instance.abrre,
      'code': instance.code,
      'country': instance.country,
      'id': instance.id,
    };
