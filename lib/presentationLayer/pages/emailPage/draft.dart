import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/draft/draft_bloc.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/email_card.dart';

import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class Draft extends StatefulWidget {
  const Draft({Key? key}) : super(key: key);

  @override
  State<Draft> createState() => _DraftState();
}

class _DraftState extends State<Draft> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getDraft(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DraftBloc, DraftState>(
      builder: (context, state) {
        switch (state.status) {
          case DraftStatus.success:
            _disableLoadMore();
            return SingleChildScrollView(
              controller: scrollController,
              child: state.draftItems!.isEmpty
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
                            itemCount: state.draftItems!.length,
                            itemBuilder: (context, index) {
                              var emailResponse = state.draftItems![index];
                              return EmailCard(
                                index: index,
                                response: emailResponse,
                              );
                            }),
                        if (!state.hasReachedMax! &&
                            state.draftItems!.isNotEmpty &&
                            state.draftItems!.length % 10 == 0)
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
          case DraftStatus.failure:
            return const Text("Error");
          default:
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p10, vertical: AppPadding.p5),
                  child: ListTile(
                    tileColor: Colors.black.withOpacity(0.04),
                    contentPadding: const EdgeInsets.all(0),
                    horizontalTitleGap: 5.0,
                    leading: const LoadingEffect(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    title: LoadingEffect(
                      child: Container(
                        height: 8,
                        width: 90,
                        color: Colors.white,
                      ),
                    ),
                    subtitle: LoadingEffect(
                      child: Container(
                        height: 8,
                        width: 70,
                        color: Colors.white,
                      ),
                    ),
                    trailing: Padding(
                      padding: const EdgeInsets.only(right: AppPadding.p8),
                      child: LoadingEffect(
                        child: Container(
                          height: 8,
                          width: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
      getDraft(context);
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

  getDraft(context) {
    BlocProvider.of<DraftBloc>(context).add(GetAllDraft());
  }
}
