// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentResponse _$DocumentResponseFromJson(Map<String, dynamic> json) =>
    DocumentResponse(
      (json['data'] as List<dynamic>?)
          ?.map((e) => DocumentDataResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['nextPage'] as int?,
      json['pageNumber'] as int?,
      json['pageSize'] as int?,
      json['previousPage'] as int?,
      json['totalCount'] as int?,
    );

Map<String, dynamic> _$DocumentResponseToJson(DocumentResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'nextPage': instance.nextPage,
      'pageNumber': instance.pageNumber,
      'pageSize': instance.pageSize,
      'previousPage': instance.previousPage,
      'totalCount': instance.totalCount,
    };

DocumentDataResponse _$DocumentDataResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentDataResponse(
      json['documentId'] as int?,
      json['documentPath'] as String?,
      json['documentStatus'] as String?,
      json['documentStatusId'] as int?,
      json['documentType'] as String?,
      json['documentTypeId'] as int?,
      json['remarks'] as String?,
      json['statusChangedBy'] as String?,
      json['uploadedBy'] as String?,
    );

Map<String, dynamic> _$DocumentDataResponseToJson(
        DocumentDataResponse instance) =>
    <String, dynamic>{
      'documentId': instance.documentId,
      'documentPath': instance.documentPath,
      'documentStatus': instance.documentStatus,
      'documentStatusId': instance.documentStatusId,
      'documentType': instance.documentType,
      'documentTypeId': instance.documentTypeId,
      'remarks': instance.remarks,
      'statusChangedBy': instance.statusChangedBy,
      'uploadedBy': instance.uploadedBy,
    };
