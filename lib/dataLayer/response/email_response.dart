import 'package:json_annotation/json_annotation.dart';
part 'email_response.g.dart';

@JsonSerializable()
class EmailResponse {
  List<EmailDataResponse>? data;
  EmailResponse(this.data);
  factory EmailResponse.fromJson(Map<String, dynamic> json) =>
      _$EmailResponseFromJson(json);
}

@JsonSerializable()
class EmailDataResponse {
  String? authorName;
  String? body;
  int? emailId;
  bool? isPostAuctionEmail;
  bool? isRead;
  int? senderUserId;
  DateTime? sentDate;
  String? subject;
  String? tenderCode;
  EmailDataResponse(
    this.authorName,
    this.body,
    this.emailId,
    this.isPostAuctionEmail,
    this.isRead,
    this.senderUserId,
    this.sentDate,
    this.subject,
    this.tenderCode,
  );
  factory EmailDataResponse.fromJson(Map<String, dynamic> json) =>
      _$EmailDataResponseFromJson(json);
}
