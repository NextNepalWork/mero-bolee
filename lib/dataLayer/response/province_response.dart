import 'package:json_annotation/json_annotation.dart';
part 'province_response.g.dart';

@JsonSerializable()
class ProvinceResponse {
  List<ProvinceDataResponse>? data;
  int? totalCount;
  ProvinceResponse(
    this.data,
    this.totalCount,
  );
  factory ProvinceResponse.fromJson(Map<String, dynamic> json) =>
      _$ProvinceResponseFromJson(json);
}

@JsonSerializable()
class ProvinceDataResponse {
  String? country;
  int? countryId;
  int? id;
  String? province;
  ProvinceDataResponse(
    this.country,
    this.countryId,
    this.id,
    this.province,
  );
  factory ProvinceDataResponse.fromJson(Map<String, dynamic> json) =>
      _$ProvinceDataResponseFromJson(json);
}
