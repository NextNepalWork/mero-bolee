import 'package:json_annotation/json_annotation.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse {
  int? companyId;
  int? companyStatusId;
  String? companyStatus;
  String? companyName;
  String? companyEmail;
  int? id;
  int? userStatusId;
  String? firstName;
  String? middleName;
  String? lastName;
  String? email;
  String? role;
  String? profilePicture;
  DateTime? created;
  DateTime? tokenExpiryTime;
  String? jwtToken;
  AuthResponse(
    this.companyId,
    this.companyStatusId,
    this.companyStatus,
    this.companyName,
    this.companyEmail,
    this.id,
    this.userStatusId,
    this.firstName,
    this.middleName,
    this.lastName,
    this.email,
    this.role,
    this.profilePicture,
    this.created,
    this.tokenExpiryTime,
    this.jwtToken,
  );
  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
