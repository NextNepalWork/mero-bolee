import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/document_repo.dart';
import 'package:mero_bolee_final/dataLayer/response/document_response.dart';
part 'document_event.dart';
part 'document_state.dart';

class DocumentBloc extends Bloc<DocumentEvent, DocumentState> {
  final DocumentRepo _documentRepo;

  DocumentBloc(this._documentRepo)
      : super(const DocumentState(
            status: DocumentStatus.initial,
            hasReachedMax: false,
            documents: [],
            pageNo: 1)) {
    on<GetAllDocuments>((event, emit) async {
      emit(await _mapDocumentFetchedToState(state, event.companyId));
    });
  }
  Future<DocumentState> _mapDocumentFetchedToState(
      DocumentState state, String companyId) async {
    if (state.hasReachedMax!) {
      return state;
    }

    try {
      if (state.status == DocumentStatus.initial) {
        final productList = await _fetchDocumentList(companyId, state.pageNo!);
        return state.copyWith(
            status: DocumentStatus.success,
            documents: productList,
            hasReachedMax: false);
      }
      final productList =
          await _fetchDocumentList(companyId, state.pageNo! + 1);
      return productList.isEmpty
          ? state.copyWith(hasReachedMax: true, pageNo: state.pageNo! + 1)
          : state.copyWith(
              status: DocumentStatus.success,
              documents: List.of(state.documents!)..addAll(productList),
              hasReachedMax: false,
              pageNo: state.pageNo! + 1);
    } on Exception {
      return state.copyWith(status: DocumentStatus.failure);
    }
  }

  Future<List<DocumentDataResponse>> _fetchDocumentList(String companyId,
      [int pageNumber = 1]) async {
    final response = await _documentRepo.getDocuments(companyId);
    if (response.data!.isNotEmpty) {
      return response.data!;
    } else {
      return [];
    }
  }
}
