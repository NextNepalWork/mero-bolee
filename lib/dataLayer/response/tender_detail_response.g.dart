// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tender_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TenderDetailResponse _$TenderDetailResponseFromJson(
        Map<String, dynamic> json) =>
    TenderDetailResponse(
      json['data'] == null
          ? null
          : TenderDataDetailResponse.fromJson(
              json['data'] as Map<String, dynamic>),
      json['message'] as String?,
      json['statusCode'] as String?,
    );

Map<String, dynamic> _$TenderDetailResponseToJson(
        TenderDetailResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': instance.message,
      'statusCode': instance.statusCode,
    };

TenderDataDetailResponse _$TenderDataDetailResponseFromJson(
        Map<String, dynamic> json) =>
    TenderDataDetailResponse(
      json['additionalRequest'] as String?,
      json['cancelRemarks'] as String?,
      json['categoryId'] as int?,
      json['categoryName'] as String?,
      json['companyId'] as int?,
      json['companyName'] as String?,
      json['createdDate'] == null
          ? null
          : DateTime.parse(json['createdDate'] as String),
      json['dateCreated'] == null
          ? null
          : DateTime.parse(json['dateCreated'] as String),
      json['dateOfExecution'] == null
          ? null
          : DateTime.parse(json['dateOfExecution'] as String),
      json['eligibilityCriteria'] as String?,
      (json['extraDocuments'] as List<dynamic>?)
          ?.map((e) => ExtraDocuments.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['liveEndDate'] == null
          ? null
          : DateTime.parse(json['liveEndDate'] as String),
      json['liveStartDate'] == null
          ? null
          : DateTime.parse(json['liveStartDate'] as String),
      json['location'] as String?,
      json['maxQuotation'] as num?,
      json['performanceRequest'] as String?,
      json['price'] as num?,
      json['product'] as String?,
      json['qualityRequest'] as String?,
      json['registrationTill'] == null
          ? null
          : DateTime.parse(json['registrationTill'] as String),
      json['size'] as String?,
      json['status'] as String?,
      json['statusId'] as int?,
      json['tenderCode'] as String?,
      json['tenderId'] as int?,
      json['tenderLiveInterval'] as int?,
      (json['tenderMaterials'] as List<dynamic>?)
          ?.map((e) => TenderMaterials.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['tenderTitle'] as String?,
    );

Map<String, dynamic> _$TenderDataDetailResponseToJson(
        TenderDataDetailResponse instance) =>
    <String, dynamic>{
      'additionalRequest': instance.additionalRequest,
      'cancelRemarks': instance.cancelRemarks,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'companyId': instance.companyId,
      'companyName': instance.companyName,
      'createdDate': instance.createdDate?.toIso8601String(),
      'dateCreated': instance.dateCreated?.toIso8601String(),
      'dateOfExecution': instance.dateOfExecution?.toIso8601String(),
      'eligibilityCriteria': instance.eligibilityCriteria,
      'extraDocuments': instance.extraDocuments,
      'liveEndDate': instance.liveEndDate?.toIso8601String(),
      'liveStartDate': instance.liveStartDate?.toIso8601String(),
      'location': instance.location,
      'maxQuotation': instance.maxQuotation,
      'performanceRequest': instance.performanceRequest,
      'price': instance.price,
      'product': instance.product,
      'qualityRequest': instance.qualityRequest,
      'registrationTill': instance.registrationTill?.toIso8601String(),
      'size': instance.size,
      'status': instance.status,
      'statusId': instance.statusId,
      'tenderCode': instance.tenderCode,
      'tenderId': instance.tenderId,
      'tenderLiveInterval': instance.tenderLiveInterval,
      'tenderMaterials': instance.tenderMaterials,
      'tenderTitle': instance.tenderTitle,
    };

ExtraDocuments _$ExtraDocumentsFromJson(Map<String, dynamic> json) =>
    ExtraDocuments(
      json['docPath'] as String?,
      json['docTitle'] as String?,
      json['id'] as int?,
    );

Map<String, dynamic> _$ExtraDocumentsToJson(ExtraDocuments instance) =>
    <String, dynamic>{
      'docPath': instance.docPath,
      'docTitle': instance.docTitle,
      'id': instance.id,
    };

TenderMaterials _$TenderMaterialsFromJson(Map<String, dynamic> json) =>
    TenderMaterials(
      json['id'] as int?,
      json['materialName'] as String?,
      json['quantity'] as int?,
      json['units'] as String?,
    );

Map<String, dynamic> _$TenderMaterialsToJson(TenderMaterials instance) =>
    <String, dynamic>{
      'id': instance.id,
      'materialName': instance.materialName,
      'quantity': instance.quantity,
      'units': instance.units,
    };
