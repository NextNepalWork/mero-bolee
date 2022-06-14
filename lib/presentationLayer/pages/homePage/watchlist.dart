import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mero_bolee_final/businessLayer/blocs/watchlist/watchlist_bloc.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class HomePageWatchList extends StatefulWidget {
  const HomePageWatchList({Key? key}) : super(key: key);

  @override
  State<HomePageWatchList> createState() => _HomePageWatchListState();
}

class _HomePageWatchListState extends State<HomePageWatchList> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getWatchList(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchListBloc, WatchListState>(
      builder: (context, state) {
        switch (state.status) {
          case WatchListStatus.success:
            _disableLoadMore();
            return SingleChildScrollView(
              controller: scrollController,
              child: state.watchList!.isEmpty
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
                            itemCount: state.watchList!.length,
                            itemBuilder: (context, index) {
                              var watchList = state.watchList![index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: AppPadding.p8,
                                    vertical: AppPadding.p5),
                                child: ListTile(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(BoxRad.br10)),
                                  tileColor: ColorManager.creamColor,
                                  title: Text(
                                    watchList.tenderTitle.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .headline1!
                                        .copyWith(fontWeight: FontWeight.w500),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(
                                        top: AppPadding.p5),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          DateFormat('MMMM dd, yyyy')
                                              .format(watchList.liveStartDate!),
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1,
                                        ),
                                        const SizedBox(
                                          width: BoxSize.s16,
                                        ),
                                        Text(
                                          watchList.categoryName.toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .subtitle1,
                                        ),
                                      ],
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                BoxRad.br8),
                                            color: ColorManager.white),
                                        child: Padding(
                                          padding: const EdgeInsets.all(6.0),
                                          child: Icon(
                                            Icons.bookmark,
                                            size: 20,
                                            color: ColorManager.primaryBlue,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: BoxSize.s8,
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                BoxRad.br8),
                                            color: ColorManager.white),
                                        child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              "Bid",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1!
                                                  .copyWith(
                                                      fontSize:
                                                          MeroFontSize.s12),
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                        if (!state.hasReachedMax! &&
                            state.watchList!.isNotEmpty &&
                            state.watchList!.length % 10 == 0)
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
          case WatchListStatus.failure:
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
                    height: 70,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(BoxRad.br10)),
                      title: LoadingEffect(
                        child: Container(
                          height: 10,
                          width: 70,
                          color: Colors.white,
                        ),
                      ),
                      subtitle: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LoadingEffect(
                            child: Container(
                              height: 10,
                              width: 70,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          LoadingEffect(
                            child: Container(
                              height: 10,
                              width: 50,
                              color: Colors.white,
                            ),
                          )
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LoadingEffect(
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(BoxRad.br8),
                                  color: ColorManager.white),
                            ),
                          ),
                          const SizedBox(
                            width: BoxSize.s8,
                          ),
                          LoadingEffect(
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(BoxRad.br8),
                                  color: ColorManager.white),
                            ),
                          ),
                        ],
                      ),
                    ));
              },
            );
        }
      },
    );
  }

  void _onScroll() {
    if (_isBottom && !isLoadingMore) {
      isLoadingMore = true;
      getWatchList(context);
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

  getWatchList(context) {
    BlocProvider.of<WatchListBloc>(context).add(GetWatchList());
  }
}
