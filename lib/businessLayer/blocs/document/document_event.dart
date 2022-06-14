part of 'document_bloc.dart';

abstract class DocumentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetAllDocuments extends DocumentEvent {
  final String companyId;
  GetAllDocuments({
    required this.companyId,
  });
  @override
  List<Object?> get props => [companyId];
}
