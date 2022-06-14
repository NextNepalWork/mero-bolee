import 'package:json_annotation/json_annotation.dart';
part 'submission_response.g.dart';

@JsonSerializable()
class SubmissionResponse {
  List<SubmissionDataResponse>? data;
  int? totalCount;
  SubmissionResponse(
    this.data,
    this.totalCount,
  );
  factory SubmissionResponse.fromJson(Map<String, dynamic> json) =>
      _$SubmissionResponseFromJson(json);
}

@JsonSerializable()
class SubmissionDataResponse {
  int? companyId;
  String? companyName;
  DateTime? createdDate;
  String? status;
  int? submissionId;
  String? title;
  SubmissionDataResponse(
    this.companyId,
    this.companyName,
    this.createdDate,
    this.status,
    this.submissionId,
    this.title,
  );
  factory SubmissionDataResponse.fromJson(Map<String, dynamic> json) =>
      _$SubmissionDataResponseFromJson(json);
}
