part of 'document_bloc.dart';

enum DocumentStatus { initial, success, failure }

class DocumentState extends Equatable {
  final List<DocumentDataResponse>? documents;
  final DocumentStatus? status;
  final bool? hasReachedMax;
  final int? pageNo;
  const DocumentState({
    this.documents,
    this.status,
    this.hasReachedMax,
    this.pageNo,
  });
  DocumentState copyWith({
    DocumentStatus? status,
    List<DocumentDataResponse>? documents,
    bool? hasReachedMax,
    int? pageNo,
  }) {
    return DocumentState(
        documents: documents ?? this.documents,
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        pageNo: pageNo ?? this.pageNo);
  }

  @override
  List<Object?> get props => [status, documents, hasReachedMax, pageNo];
}
