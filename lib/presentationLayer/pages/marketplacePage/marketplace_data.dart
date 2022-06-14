import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/marketplace/marketplace_bloc.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/bid_card.dart';

import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class MarketPlaceData extends StatefulWidget {
  const MarketPlaceData({Key? key}) : super(key: key);

  @override
  State<MarketPlaceData> createState() => _MarketPlaceDataState();
}

class _MarketPlaceDataState extends State<MarketPlaceData> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getMarketPlace(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketPlaceBloc, MarketPlaceState>(
      builder: (context, state) {
        switch (state.status) {
          case MarketPlaceStatus.success:
            _disableLoadMore();
            return SingleChildScrollView(
              controller: scrollController,
              child: state.marketplace!.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 170),
                        child: Text(
                          "Record Not Found",
                          style: Theme.of(context).textTheme.headline2,
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.marketplace!.length,
                            itemBuilder: (context, index) {
                              var marketplace = state.marketplace![index];
                              return MarketPlaceCard(
                                tenderId: marketplace.tenderId ?? 0,
                                response: marketplace,
                              );
                            }),
                        if (!state.hasReachedMax! &&
                            state.marketplace!.isNotEmpty &&
                            state.marketplace!.length % 10 == 0)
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
          case MarketPlaceStatus.failure:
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
      getMarketPlace(context);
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

  getMarketPlace(context) {
    BlocProvider.of<MarketPlaceBloc>(context).add(GetMarketPlace());
  }
}
