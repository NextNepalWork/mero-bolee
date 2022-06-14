part of 'tender_detail_bloc.dart';

abstract class TenderDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetTenderDetail extends TenderDetailEvent {
  final int tenderId;
  GetTenderDetail({
    required this.tenderId,
  });
  @override
  List<Object?> get props => [tenderId];
}
