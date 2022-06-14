import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/history/history_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/upcoming/upcoming_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/watchlist/watchlist_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/history_repo.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/history.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/upcoming_bid.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/watchlist.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';
import 'package:pie_chart/pie_chart.dart';

class SupplierHome extends StatefulWidget {
  const SupplierHome({Key? key}) : super(key: key);

  @override
  State<SupplierHome> createState() => _SupplierHomeState();
}

class _SupplierHomeState extends State<SupplierHome>
    with TickerProviderStateMixin {
  TabController? _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  Map<String, double> dataMap = {
    "a": 800,
    "b": 120,
    "c": 155,
  };

  final colorList = <Color>[Colors.red, Colors.blue, Colors.green];

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p3),
        child: Column(
          children: [
            pieChart(context),
            Expanded(
              flex: 3,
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
                        horizontal: AppPadding.p8,
                      ),
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(BoxRad.br5),
                              topRight: Radius.circular(BoxRad.br5))),
                      child: TabBar(
                        controller: _tabController,
                        //isScrollable: true,
                        labelPadding:
                            const EdgeInsets.symmetric(horizontal: 1.0),
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorPadding: const EdgeInsets.all(2),
                        indicatorColor: Theme.of(context).primaryColor,
                        unselectedLabelColor: Colors.black87,
                        labelColor: Theme.of(context).primaryColor,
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
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: [
                        BlocProvider(
                          create: (context) =>
                              UpcomingBloc(RealMarketPlaceRepo()),
                          child: const HomeUpcomingBids(),
                        ),
                        BlocProvider(
                            create: (context) =>
                                WatchListBloc(RealMarketPlaceRepo()),
                            child: const HomePageWatchList()),
                        BlocProvider(
                            create: (context) => HistoryBloc(RealHistoryRepo()),
                            child: const HomePageHistory()),
                      ],
                    ))
                  ],
                ),
              ),
            ),
          ],
        ));
  }

  Expanded pieChart(BuildContext context) {
    return Expanded(
        flex: 2,
        child: SizedBox(
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(BoxRad.br15)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: AppPadding.p15, top: AppPadding.p15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "  Bid Statics",
                            style: Theme.of(context).textTheme.headline1,
                          ),
                          const SizedBox(
                            height: BoxSize.s5,
                          ),
                          Text(
                            "  Active Bids",
                            style: Theme.of(context).textTheme.subtitle1,
                          ),
                          const SizedBox(
                            height: BoxSize.s8,
                          ),
                          customTile(
                            title: context.read<WatchListBloc>().totalCount,
                          ),
                          customTile(
                              icon: Icons.bar_chart,
                              color: ColorManager.decorationColor1,
                              color1: Colors.red,
                              //  title: context.r,
                              subTitle: "Upcoming Bids"),
                          customTile(
                              icon: Icons.show_chart,
                              title: "155",
                              color: ColorManager.decorationColor2,
                              color1: Colors.green,
                              subTitle: "Bids Token"),
                        ],
                      ),
                    )),
                Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: AppPadding.p20 + AppPadding.p8,
                          right: AppPadding.p8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PieChart(
                            dataMap: dataMap,
                            animationDuration:
                                const Duration(milliseconds: 300),
                            chartLegendSpacing: 15,
                            centerText: "350",
                            centerTextStyle:
                                Theme.of(context).textTheme.headline1,
                            chartRadius:
                                MediaQuery.of(context).size.width / 2.7,
                            colorList: colorList,
                            chartType: ChartType.ring,
                            legendOptions: const LegendOptions(
                              showLegends: false,
                            ),
                            chartValuesOptions: const ChartValuesOptions(
                              showChartValues: false,
                            ),
                          ),
                          const SizedBox(
                            height: BoxSize.s10,
                          ),
                          Text(
                            "Recently Updated",
                            style: Theme.of(context).textTheme.subtitle1,
                          )
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ));
  }

  customTile(
      {Color? color,
      Color? color1,
      IconData? icon,
      String? title,
      String? subTitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BoxSize.s8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 45,
            width: 45,
            child: Icon(
              icon ?? Icons.favorite,
              color: color1 ?? ColorManager.primaryBlue,
            ),
            decoration: BoxDecoration(
                color: color ?? ColorManager.decorationColor,
                borderRadius: BorderRadius.circular(BoxRad.br10)),
          ),
          const SizedBox(
            width: BoxSize.s10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title ?? "25",
                style: Theme.of(context).textTheme.headline2,
              ),
              Text(
                subTitle ?? "Watchlist",
                style: Theme.of(context).textTheme.subtitle1,
              )
            ],
          )
        ],
      ),
    );
  }
}
