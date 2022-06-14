// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      json['companyId'] as int?,
      json['companyStatusId'] as int?,
      json['companyStatus'] as String?,
      json['companyName'] as String?,
      json['companyEmail'] as String?,
      json['id'] as int?,
      json['userStatusId'] as int?,
      json['firstName'] as String?,
      json['middleName'] as String?,
      json['lastName'] as String?,
      json['email'] as String?,
      json['role'] as String?,
      json['profilePicture'] as String?,
      json['created'] == null
          ? null
          : DateTime.parse(json['created'] as String),
      json['tokenExpiryTime'] == null
          ? null
          : DateTime.parse(json['tokenExpiryTime'] as String),
      json['jwtToken'] as String?,
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'companyId': instance.companyId,
      'companyStatusId': instance.companyStatusId,
      'companyStatus': instance.companyStatus,
      'companyName': instance.companyName,
      'companyEmail': instance.companyEmail,
      'id': instance.id,
      'userStatusId': instance.userStatusId,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'lastName': instance.lastName,
      'email': instance.email,
      'role': instance.role,
      'profilePicture': instance.profilePicture,
      'created': instance.created?.toIso8601String(),
      'tokenExpiryTime': instance.tokenExpiryTime?.toIso8601String(),
      'jwtToken': instance.jwtToken,
    };
