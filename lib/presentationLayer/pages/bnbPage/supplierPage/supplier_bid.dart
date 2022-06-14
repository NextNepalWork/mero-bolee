import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/history/history_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/upcoming/upcoming_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/watchlist/watchlist_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/history_repo.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/bid_card.dart';
import 'package:mero_bolee_final/presentationLayer/pages/marketplacePage/upcoming_bids.dart';
import 'package:mero_bolee_final/presentationLayer/pages/marketplacePage/watchlist_data.dart';

import 'package:mero_bolee_final/utils/constants.dart';

class SupplierBid extends StatefulWidget {
  const SupplierBid({Key? key}) : super(key: key);

  @override
  State<SupplierBid> createState() => _SupplierBidState();
}

class _SupplierBidState extends State<SupplierBid>
    with TickerProviderStateMixin {
  TabController? _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p5),
      child: Column(
        children: [
          Expanded(
            child: Card(
              margin: const EdgeInsets.only(
                  left: AppPadding.p3,
                  right: AppPadding.p3,
                  top: AppPadding.p8),
              elevation: 0,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(BoxRad.br15),
                      topRight: Radius.circular(BoxRad.br15))),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p8, vertical: AppPadding.p5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(BoxRad.br5),
                      color: Colors.white,
                    ),
                    child: TabBar(
                      controller: _tabController,
                      //isScrollable: true,
                      labelPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: const EdgeInsets.all(4),
                      indicator: ShapeDecoration(
                          color: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(BoxRad.br5))),
                      unselectedLabelColor: Colors.black87,
                      labelColor: Colors.white,
                      tabs: const [
                        Tab(
                          text: "Upcoming Bids",
                        ),
                        Tab(
                          text: "WatchList",
                        ),
                        Tab(
                          text: "History",
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                      child: TabBarView(
                    //  physics: const NeverScrollableScrollPhysics(),
                    controller: _tabController,
                    children: [
                      BlocProvider(
                          create: (context) =>
                              UpcomingBloc(RealMarketPlaceRepo()),
                          child: const UpcomingBids()),
                      BlocProvider(
                          create: (context) =>
                              WatchListBloc(RealMarketPlaceRepo()),
                          child: const WatchListData()),
                      BlocProvider(
                        create: (context) => HistoryBloc(RealHistoryRepo()),
                        child: const History(),
                      )
                    ],
                  ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
