// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailResponse _$EmailResponseFromJson(Map<String, dynamic> json) =>
    EmailResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) => EmailDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EmailResponseToJson(EmailResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

EmailDataResponse _$EmailDataResponseFromJson(Map<String, dynamic> json) =>
    EmailDataResponse(
      json['authorName'] as String?,
      json['body'] as String?,
      json['emailId'] as int?,
      json['isPostAuctionEmail'] as bool?,
      json['isRead'] as bool?,
      json['senderUserId'] as int?,
      json['sentDate'] == null
          ? null
          : DateTime.parse(json['sentDate'] as String),
      json['subject'] as String?,
      json['tenderCode'] as String?,
    );

Map<String, dynamic> _$EmailDataResponseToJson(EmailDataResponse instance) =>
    <String, dynamic>{
      'authorName': instance.authorName,
      'body': instance.body,
      'emailId': instance.emailId,
      'isPostAuctionEmail': instance.isPostAuctionEmail,
      'isRead': instance.isRead,
      'senderUserId': instance.senderUserId,
      'sentDate': instance.sentDate?.toIso8601String(),
      'subject': instance.subject,
      'tenderCode': instance.tenderCode,
    };
