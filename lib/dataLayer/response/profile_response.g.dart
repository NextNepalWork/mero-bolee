// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponse _$ProfileResponseFromJson(Map<String, dynamic> json) =>
    ProfileResponse(
      json['data'] == null
          ? null
          : ProfileDataResponse.fromJson(json['data'] as Map<String, dynamic>),
      json['message'] as String?,
      json['statusCode'] as String?,
    );

Map<String, dynamic> _$ProfileResponseToJson(ProfileResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
      'statusCode': instance.statusCode,
    };

ProfileDataResponse _$ProfileDataResponseFromJson(Map<String, dynamic> json) =>
    ProfileDataResponse(
      json['designation'] as String?,
      json['email'] as String?,
      json['firstName'] as String?,
      json['id'] as int?,
      json['lastName'] as String?,
      json['middleName'] as String?,
      json['profilePicture'] as String?,
      json['status'] as String?,
      (json['userCompanies'] as List<dynamic>?)
          ?.map(
              (e) => UserCompaniesResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProfileDataResponseToJson(
        ProfileDataResponse instance) =>
    <String, dynamic>{
      'designation': instance.designation,
      'email': instance.email,
      'firstName': instance.firstName,
      'id': instance.id,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'profilePicture': instance.profilePicture,
      'status': instance.status,
      'userCompanies': instance.userCompanies,
    };

UserCompaniesResponse _$UserCompaniesResponseFromJson(
        Map<String, dynamic> json) =>
    UserCompaniesResponse(
      json['address1'] as String?,
      json['address2'] as String?,
      json['address3'] as String?,
      json['city'] as String?,
      json['code'] as String?,
      json['country'] as String?,
      json['email'] as String?,
      json['id'] as int?,
      json['mobileNumber'] as String?,
      json['name'] as String?,
      json['phoneNumber'] as String?,
      json['province'] as String?,
      json['registeredDate'] == null
          ? null
          : DateTime.parse(json['registeredDate'] as String),
      json['status'] as String?,
      json['website'] as String?,
      json['zip'] as String?,
    );

Map<String, dynamic> _$UserCompaniesResponseToJson(
        UserCompaniesResponse instance) =>
    <String, dynamic>{
      'address1': instance.address1,
      'address2': instance.address2,
      'address3': instance.address3,
      'city': instance.city,
      'code': instance.code,
      'country': instance.country,
      'email': instance.email,
      'id': instance.id,
      'mobileNumber': instance.mobileNumber,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'province': instance.province,
      'registeredDate': instance.registeredDate?.toIso8601String(),
      'status': instance.status,
      'website': instance.website,
      'zip': instance.zip,
    };
