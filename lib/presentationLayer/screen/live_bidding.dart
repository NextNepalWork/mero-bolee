import 'package:flutter/material.dart';
import 'package:mero_bolee_final/dataLayer/model/bid_log_model.dart';
import 'package:mero_bolee_final/utils/color_manager.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class LiveBiddingScreen extends StatelessWidget {
  const LiveBiddingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Stack(
            children: [
              Card(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Tender Name 1",
                        style: Theme.of(context).textTheme.headline1,
                      ),
                    ),
                    const Padding(
                      padding:
                          EdgeInsets.only(left: 8.0, bottom: AppPadding.p15),
                      child: Text("23/04/2022 3:30pm"),
                    ),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p10,
                            vertical: AppPadding.p5),
                        decoration: BoxDecoration(
                            color: ColorManager.redColor,
                            borderRadius: BorderRadius.circular(BoxRad.br5)),
                        child: Text(
                          "Final Round",
                          style: Theme.of(context)
                              .textTheme
                              .headline1!
                              .copyWith(
                                  color: ColorManager.white,
                                  fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: BoxSize.s16,
                    ),
                    Container(
                      margin:
                          const EdgeInsets.symmetric(horizontal: AppMargin.m10),
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(BoxRad.br10)),
                      child: Row(
                        children: [
                          Expanded(
                              child: Column(
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  RichText(
                                      text: TextSpan(children: [
                                    TextSpan(
                                        text: "L1  ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline1!
                                            .copyWith(
                                                color: Colors.green,
                                                fontSize: MeroFontSize.s18)),
                                    TextSpan(
                                        text: "L2  ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline1!
                                            .copyWith(
                                                color: Colors.yellow,
                                                fontSize: MeroFontSize.s18)),
                                    TextSpan(
                                        text: "L3",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline1!
                                            .copyWith(
                                                fontSize: MeroFontSize.s18))
                                  ])),
                                  const SizedBox(
                                    height: BoxSize.s10,
                                  ),
                                  Text(
                                    "Current Position",
                                    style:
                                        Theme.of(context).textTheme.subtitle1,
                                  )
                                ],
                              ),
                            ],
                          )),
                          Container(
                            width: 2,
                            height: 70,
                            color: Colors.grey,
                          ),
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppPadding.p15),
                            child: Column(
                              children: [
                                Text(
                                  "NPR 4500",
                                  style: Theme.of(context).textTheme.headline1,
                                ),
                                const SizedBox(
                                  height: BoxSize.s10,
                                ),
                                Text(
                                  "Current Bid",
                                  style: Theme.of(context).textTheme.subtitle1,
                                )
                              ],
                            ),
                          ))
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                              height: 10, color: const Color(0xffEEEEEE)),
                        ),
                        Expanded(
                          child: Container(
                            height: 10,
                            color: Colors.red,
                          ),
                        )
                      ],
                    ),
                    Center(
                      child: TextButton.icon(
                          style: TextButton.styleFrom(
                              primary: ColorManager.redColor),
                          onPressed: () {},
                          icon: const Icon(Icons.timer),
                          label: Text(
                            "1m 20s Remaining",
                            style: Theme.of(context)
                                .textTheme
                                .headline1!
                                .copyWith(color: ColorManager.redColor),
                          )),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: AppPadding.p15, bottom: AppPadding.p15),
                          child: Text(
                            "Bid Log",
                            style: Theme.of(context).textTheme.headline1,
                          ),
                        ),
                        ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppPadding.p15),
                          itemCount: bidLogData.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            var bidData = bidLogData[index];
                            return Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 43),
                                    child: Text(bidData.time.toString(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .headline2!
                                            .copyWith(
                                                fontWeight: FontWeight.normal)),
                                  ),
                                ),
                                Expanded(
                                  flex: 6,
                                  child: Row(
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                height: 13,
                                                width: 13,
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: ColorManager
                                                            .redColor,
                                                        width: 2),
                                                    shape: BoxShape.circle),
                                              ),
                                              Container(
                                                height: 48,
                                                width: 2,
                                                color: index ==
                                                        bidLogData.length - 1
                                                    ? Colors.transparent
                                                    : Colors.grey,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 48),
                                              child: RichText(
                                                  text: TextSpan(children: [
                                                TextSpan(
                                                    text: "   " +
                                                        bidData.bidTitle
                                                            .toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headline2),
                                                TextSpan(
                                                    text: " " +
                                                        bidData.pastTime
                                                            .toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .subtitle1)
                                              ])))
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            );
                          },
                        ),
                        Center(
                          child: Padding(
                            padding:
                                const EdgeInsets.only(right: 10.0, top: 5.0),
                            child: MaterialButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(BoxRad.br8)),
                              color: ColorManager.primaryBlue,
                              onPressed: () {},
                              child: Text(
                                "Download contract".toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .headline2!
                                    .copyWith(
                                        color: ColorManager.white,
                                        fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: BoxSize.s16,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10.0, top: 5.0),
                    child: MaterialButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(BoxRad.br8)),
                      color: ColorManager.primaryBlue,
                      onPressed: () {
                        showModalBottomSheet(
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(15),
                                    topRight: Radius.circular(15))),
                            context: context,
                            builder: (context) {
                              return Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: AppPadding.p15,
                                            vertical: AppPadding.p10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Item",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1!
                                                  .copyWith(
                                                      color: ColorManager
                                                          .primaryBlue),
                                            ),
                                            Text(
                                              "Quantity",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1!
                                                  .copyWith(
                                                      color: ColorManager
                                                          .primaryBlue),
                                            ),
                                            Text(
                                              "Bid",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline1!
                                                  .copyWith(
                                                      color: ColorManager
                                                          .primaryBlue),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Divider(
                                        thickness: 1,
                                      ),
                                      ListView.builder(
                                        itemCount: bidData.length,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: AppPadding.p15,
                                            vertical: AppPadding.p10),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          var tenderData = bidData[index];
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: AppPadding.p10),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Text(
                                                    tenderData.item.toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headline2!
                                                        .copyWith(
                                                            color: ColorManager
                                                                .blackColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: Text(
                                                    tenderData.quantity
                                                        .toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headline2!
                                                        .copyWith(
                                                            color: ColorManager
                                                                .blackColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            AppPadding.p3),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    BoxRad.br8),
                                                        border: Border.all(
                                                            color: ColorManager
                                                                .lightGrey)),
                                                    child: Text(
                                                      tenderData.bid.toString(),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .headline2!
                                                          .copyWith(
                                                            color: ColorManager
                                                                .blackColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      const Divider(
                                        thickness: 1,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: AppPadding.p15,
                                            vertical: AppPadding.p10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Set Automatic Pricing",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headline2!
                                                  .copyWith(
                                                      color: ColorManager
                                                          .blackColor,
                                                      fontWeight:
                                                          FontWeight.normal),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal:
                                                          AppPadding.p15,
                                                      vertical: AppPadding.p3),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          BoxRad.br8),
                                                  border: Border.all(
                                                      color: ColorManager
                                                          .lightGrey)),
                                              child: Text(
                                                "3.5%",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headline2!
                                                    .copyWith(
                                                      color: ColorManager
                                                          .blackColor,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: AppPadding.p10,
                                            vertical: AppPadding.p5),
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: AppPadding.p12),
                                        height: 30,
                                        color: const Color(0xffE3EEFF),
                                        child: const Align(
                                            alignment: Alignment.topRight,
                                            child: Text("NPR 55000")),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 80,
                                    width: double.infinity,
                                    child: Card(
                                      color: ColorManager.primaryBlue,
                                      margin: EdgeInsets.zero,
                                      child: MaterialButton(
                                        onPressed: () {},
                                        child: Text(
                                          "Bid NPR 17100",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headline1!
                                              .copyWith(
                                                  color: ColorManager.white,
                                                  fontSize: MeroFontSize.s20),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              );
                            });
                      },
                      child: Text(
                        "View Detail",
                        style: Theme.of(context).textTheme.headline2!.copyWith(
                            color: ColorManager.white,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  )),
            ],
          ),
          SizedBox(
            height: 100,
            width: double.infinity,
            child: Card(
              color: ColorManager.primaryBlue,
              margin: EdgeInsets.zero,
              child: MaterialButton(
                onPressed: () {},
                child: Text(
                  "Bid Now",
                  style: Theme.of(context).textTheme.headline1!.copyWith(
                      color: ColorManager.white, fontSize: MeroFontSize.s20),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
