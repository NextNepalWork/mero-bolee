import 'package:json_annotation/json_annotation.dart';
part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  ProfileDataResponse? data;
  String? message;
  String? statusCode;
  ProfileResponse(
    this.data,
    this.message,
    this.statusCode,
  );
  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}

@JsonSerializable()
class ProfileDataResponse {
  String? designation;
  String? email;
  String? firstName;
  int? id;
  String? lastName;
  String? middleName;
  String? profilePicture;
  String? status;
  List<UserCompaniesResponse>? userCompanies;
  ProfileDataResponse(
    this.designation,
    this.email,
    this.firstName,
    this.id,
    this.lastName,
    this.middleName,
    this.profilePicture,
    this.status,
    this.userCompanies,
  );
  factory ProfileDataResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataResponseFromJson(json);
}

@JsonSerializable()
class UserCompaniesResponse {
  String? address1;
  String? address2;
  String? address3;
  String? city;
  String? code;
  String? country;
  String? email;
  int? id;
  String? mobileNumber;
  String? name;
  String? phoneNumber;
  String? province;
  DateTime? registeredDate;
  String? status;
  String? website;
  String? zip;
  UserCompaniesResponse(
    this.address1,
    this.address2,
    this.address3,
    this.city,
    this.code,
    this.country,
    this.email,
    this.id,
    this.mobileNumber,
    this.name,
    this.phoneNumber,
    this.province,
    this.registeredDate,
    this.status,
    this.website,
    this.zip,
  );
  factory UserCompaniesResponse.fromJson(Map<String, dynamic> json) =>
      _$UserCompaniesResponseFromJson(json);
}
