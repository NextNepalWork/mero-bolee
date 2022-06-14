import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/marketplace/marketplace_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/upcoming/upcoming_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/presentationLayer/pages/marketplacePage/marketplace_data.dart';
import 'package:mero_bolee_final/presentationLayer/pages/marketplacePage/upcoming_bids.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class SupplierMarketPlace extends StatefulWidget {
  const SupplierMarketPlace({Key? key}) : super(key: key);

  @override
  State<SupplierMarketPlace> createState() => _SupplierMarketPlaceState();
}

class _SupplierMarketPlaceState extends State<SupplierMarketPlace> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            flex: 3,
            child: Card(
              margin: const EdgeInsets.only(
                  left: AppPadding.p3,
                  right: AppPadding.p3,
                  top: AppPadding.p8),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(BoxRad.br10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p16, vertical: AppPadding.p14),
                    child: Text(
                      "Upcoming Bids",
                      style: Theme.of(context).textTheme.headline1,
                    ),
                  ),
                  Expanded(
                    child: BlocProvider(
                        create: (context) =>
                            UpcomingBloc(RealMarketPlaceRepo()),
                        child: const UpcomingBids()),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(
            height: BoxSize.s16,
          ),
          Expanded(
            flex: 4,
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
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppPadding.p16, vertical: AppPadding.p14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Marketplace",
                          style: Theme.of(context).textTheme.headline1,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppMargin.m8, vertical: AppMargin.m5),
                          decoration: BoxDecoration(
                              color: ColorManager.creamColor,
                              borderRadius: BorderRadius.circular(BoxRad.br5)),
                          child: Row(
                            children: [
                              Text(
                                "Filter",
                                style: Theme.of(context)
                                    .textTheme
                                    .headline2!
                                    .copyWith(color: Colors.grey),
                              ),
                              const Icon(
                                Icons.arrow_drop_down,
                                color: Colors.grey,
                              )
                            ],
                          ),
                        )
                        // TextButton.icon(
                        //     onPressed: () {},
                        //     icon: Icon(Icons.arrow_downward),
                        //     label: Text("Filter"))
                      ],
                    ),
                  ),
                  Expanded(
                      child: BlocProvider(
                    create: (context) => MarketPlaceBloc(RealMarketPlaceRepo()),
                    child: const MarketPlaceData(),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
