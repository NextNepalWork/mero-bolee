class DetailEmailResponse {
  DetailEmailDataResponse? data;
  String? message;
  String? statusCode;
  DetailEmailResponse(
    this.data,
    this.message,
    this.statusCode,
  );
}

class DetailEmailDataResponse {
  String? authorName;
  String? body;
  int? emailId;
  bool? isPostAuctionEmail;
  bool? isRead;
  int? senderUserId;
  DateTime? sentDate;
  String? subject;
  String? tenderCode;
  DetailEmailDataResponse(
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
}
