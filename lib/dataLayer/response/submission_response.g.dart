// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmissionResponse _$SubmissionResponseFromJson(Map<String, dynamic> json) =>
    SubmissionResponse(
      (json['data'] as List<dynamic>?)
          ?.map(
              (e) => SubmissionDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['totalCount'] as int?,
    );

Map<String, dynamic> _$SubmissionResponseToJson(SubmissionResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'totalCount': instance.totalCount,
    };

SubmissionDataResponse _$SubmissionDataResponseFromJson(
        Map<String, dynamic> json) =>
    SubmissionDataResponse(
      json['companyId'] as int?,
      json['companyName'] as String?,
      json['createdDate'] == null
          ? null
          : DateTime.parse(json['createdDate'] as String),
      json['status'] as String?,
      json['submissionId'] as int?,
      json['title'] as String?,
    );

Map<String, dynamic> _$SubmissionDataResponseToJson(
        SubmissionDataResponse instance) =>
    <String, dynamic>{
      'companyId': instance.companyId,
      'companyName': instance.companyName,
      'createdDate': instance.createdDate?.toIso8601String(),
      'status': instance.status,
      'submissionId': instance.submissionId,
      'title': instance.title,
    };
