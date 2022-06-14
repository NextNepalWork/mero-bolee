import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mero_bolee_final/dataLayer/response/marketplace_response.dart';
import 'package:mero_bolee_final/presentationLayer/screen/detail_screen.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class HistoryCard extends StatelessWidget {
  final int tenderId;
  const HistoryCard({Key? key, required this.tenderId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(
          bottom: 8.0,
          right: 8.0,
          left: 8.0,
        ),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AuctionDetail(
                        tenderId: tenderId,
                      )),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(BoxRad.br10),
                color: ColorManager.creamColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product",
                            style: Theme.of(context).textTheme.headline3,
                          ),
                          titleText(context: context),
                          titleText(context: context, title: "Size"),
                          titleText(context: context, title: "Location"),
                          titleText(context: context, title: "Starts at"),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 7,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product Name",
                            style: Theme.of(context).textTheme.headline3,
                          ),
                          titleText(context: context, title: "time"),
                          titleText(context: context, title: "Size"),
                          titleText(context: context, title: "Location"),
                          titleText(context: context, title: "Starts at"),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          meroContainer(
                              icon: Icon(
                            Icons.bookmark,
                            size: 20,
                            color: ColorManager.primaryBlue,
                          )),
                          const SizedBox(
                            height: 10,
                          ),
                          meroContainer(
                              icon: Icon(
                            Icons.edit,
                            size: 20,
                            color: ColorManager.primaryBlue,
                          )),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: BoxSize.s8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Unique Code",
                        style: Theme.of(context).textTheme.subtitle1),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p10, vertical: AppPadding.p8),
                      decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(.7),
                          borderRadius: BorderRadius.circular(BoxRad.br5)),
                      child: Text(
                        "NPR 2500/-",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: ColorManager.white),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}

class MarketPlaceCard extends StatelessWidget {
  final int tenderId;
  final MarketPlaceDataResponse response;
  const MarketPlaceCard(
      {Key? key, required this.tenderId, required this.response})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(
          bottom: 8.0,
          right: 8.0,
          left: 8.0,
        ),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AuctionDetail(
                        tenderId: tenderId,
                      )),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(BoxRad.br10),
                color: ColorManager.creamColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Product",
                            style: Theme.of(context).textTheme.headline3,
                          ),
                          titleText(context: context),
                          titleText(context: context, title: "Size"),
                          titleText(context: context, title: "Location"),
                          titleText(context: context, title: "Starts at"),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 7,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            response.product.toString(),
                            style: Theme.of(context).textTheme.headline3,
                          ),
                          titleText(
                            context: context,
                            title: DateFormat('MMMM dd, yyyy ')
                                .format(response.dateOfExecution!),
                          ),
                          titleText(
                              context: context,
                              title: response.size.toString()),
                          titleText(
                              context: context,
                              title: response.location.toString()),
                          titleText(
                            context: context,
                            title: DateFormat('kk:mm a')
                                .format(response.liveStartDate!),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          meroContainer(
                              icon: Icon(
                            Icons.bookmark,
                            size: 20,
                            color: ColorManager.primaryBlue,
                          )),
                          const SizedBox(
                            height: 10,
                          ),
                          meroContainer(
                              icon: Icon(
                            Icons.edit,
                            size: 20,
                            color: ColorManager.primaryBlue,
                          )),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: BoxSize.s8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(response.tenderCode.toString(),
                        style: Theme.of(context).textTheme.subtitle1),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p10, vertical: AppPadding.p8),
                      decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(.7),
                          borderRadius: BorderRadius.circular(BoxRad.br5)),
                      child: Text(
                        "NPR " + response.price.toString().split('.').first,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: ColorManager.white),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}

meroContainer({
  Widget? icon,
}) {
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(BoxRad.br8),
        color: ColorManager.white),
    child: Padding(
      padding: const EdgeInsets.all(6.0),
      child: icon,
    ),
  );
}

titleText({BuildContext? context, String? title}) {
  return Text(title ?? "Date of execution",
      style: Theme.of(context!).textTheme.subtitle1);
}
