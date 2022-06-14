import 'package:json_annotation/json_annotation.dart';
part 'country_response.g.dart';

@JsonSerializable()
class CountryResponse {
  List<CountryDataResponse>? data;
  int? totalCount;
  CountryResponse(
    this.data,
    this.totalCount,
  );
  factory CountryResponse.fromJson(Map<String, dynamic> json) =>
      _$CountryResponseFromJson(json);
}

@JsonSerializable()
class CountryDataResponse {
  String? abrre;
  String? code;
  String? country;
  int? id;
  CountryDataResponse(
    this.abrre,
    this.code,
    this.country,
    this.id,
  );
  factory CountryDataResponse.fromJson(Map<String, dynamic> json) =>
      _$CountryDataResponseFromJson(json);
}
