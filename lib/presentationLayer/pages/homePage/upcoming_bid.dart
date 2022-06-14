import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/upcoming/upcoming_bloc.dart';

import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class HomeUpcomingBids extends StatefulWidget {
  const HomeUpcomingBids({Key? key}) : super(key: key);

  @override
  State<HomeUpcomingBids> createState() => _HomeUpcomingBidsState();
}

class _HomeUpcomingBidsState extends State<HomeUpcomingBids> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getUpcomingBids(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpcomingBloc, UpcomingState>(
      builder: (context, state) {
        switch (state.status) {
          case UpcomingStatus.success:
            _disableLoadMore();
            return SingleChildScrollView(
              controller: scrollController,
              child: state.upcoming!.isEmpty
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
                            itemCount: state.upcoming!.length,
                            itemBuilder: (context, index) {
                              var upcoming = state.upcoming![index];
                              return ListTile(
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(BoxRad.br10)),
                                tileColor: ColorManager.creamColor,
                                title: Text(
                                  "Title One",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headline1!
                                      .copyWith(fontWeight: FontWeight.w500),
                                ),
                                subtitle: Padding(
                                  padding:
                                      const EdgeInsets.only(top: AppPadding.p5),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Date & Time",
                                        style: Theme.of(context)
                                            .textTheme
                                            .subtitle1,
                                      ),
                                      const SizedBox(
                                        width: BoxSize.s16,
                                      ),
                                      Text(
                                        "Size",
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
                                          borderRadius:
                                              BorderRadius.circular(BoxRad.br8),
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
                                          borderRadius:
                                              BorderRadius.circular(BoxRad.br8),
                                          color: ColorManager.white),
                                      child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            "Bid",
                                            style: Theme.of(context)
                                                .textTheme
                                                .headline1!
                                                .copyWith(
                                                    fontSize: MeroFontSize.s12),
                                          )),
                                    ),
                                  ],
                                ),
                              );
                            }),
                        if (!state.hasReachedMax! &&
                            state.upcoming!.isNotEmpty &&
                            state.upcoming!.length % 10 == 0)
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
          case UpcomingStatus.failure:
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
      getUpcomingBids(context);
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

  getUpcomingBids(context) {
    BlocProvider.of<UpcomingBloc>(context).add(GetUpcomingBids());
  }
}
