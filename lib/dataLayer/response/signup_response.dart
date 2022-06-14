import 'package:json_annotation/json_annotation.dart';
part 'signup_response.g.dart';

@JsonSerializable()
class SignUpResponse {
  int? data;
  String? message;
  String? statusCode;
  SignUpResponse(
    this.data,
    this.message,
    this.statusCode,
  );
}
