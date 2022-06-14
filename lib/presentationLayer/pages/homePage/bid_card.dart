import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/history/history_bloc.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/bid_card.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class History extends StatefulWidget {
  const History({Key? key}) : super(key: key);

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getAllHistory(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryBloc, HistoryState>(
      builder: (context, state) {
        switch (state.status) {
          case HistoryStatus.success:
            _disableLoadMore();
            return SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.history!.length,
                      itemBuilder: (context, index) {
                        var document = state.history![index];
                        return HistoryCard(tenderId: document.tenderId ?? 0);
                      }),
                  if (!state.hasReachedMax! &&
                      state.history!.isNotEmpty &&
                      state.history!.length % 10 == 0)
                    Center(
                      child: Container(
                          margin: const EdgeInsets.all(16.0),
                          width: 24.0,
                          height: 24.0,
                          child: const CircularProgressIndicator()),
                    ),
                ],
              ),
            );
          case HistoryStatus.failure:
            return const Text("Error");
          default:
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.black.withOpacity(0.04),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p10, vertical: AppPadding.p5),
                  margin: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p10, vertical: AppPadding.p5),
                  height: 140,
                  child: Row(
                    children: [
                      Expanded(
                          flex: 6,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 60,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 90,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 40,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 65,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 65,
                                height: 10,
                              )),
                              const SizedBox(
                                height: 10,
                              ),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 110,
                                height: 10,
                              ))
                            ],
                          )),
                      Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 60,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 90,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 40,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 65,
                                height: 10,
                              )),
                              LoadingEffect(
                                  child: Container(
                                color: Colors.white,
                                width: 65,
                                height: 10,
                              )),
                              const SizedBox(
                                height: 30,
                              ),
                            ],
                          )),
                      Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LoadingEffect(
                                  child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.0),
                                  color: Colors.white,
                                ),
                              )),
                              LoadingEffect(
                                  child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.0),
                                  color: Colors.white,
                                ),
                              )),
                              LoadingEffect(
                                  child: Container(
                                width: 100,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5.0),
                                  color: Colors.white,
                                ),
                              )),
                            ],
                          )),
                    ],
                  ),
                );
              },
            );
        }
      },
    );
  }

  void _onScroll() {
    if (_isBottom && !isLoadingMore) {
      isLoadingMore = true;
      getAllHistory(context);
    }
  }

  _disableLoadMore() {
    isLoadingMore = false;
  }

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll);
  }

  getAllHistory(context) {
    BlocProvider.of<HistoryBloc>(context).add(GetAllHistory());
  }
}
