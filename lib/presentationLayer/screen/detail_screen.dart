import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mero_bolee_final/businessLayer/blocs/tenderDetail/tender_detail_bloc.dart';
import 'package:mero_bolee_final/utils/color_manager.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class AuctionDetail extends StatefulWidget {
  final int tenderId;
  const AuctionDetail({Key? key, required this.tenderId}) : super(key: key);

  @override
  State<AuctionDetail> createState() => _AuctionDetailState();
}

class _AuctionDetailState extends State<AuctionDetail> {
  @override
  void initState() {
    getTenderDetail(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: false,
          title: const Text("Tender Detail"),
        ),
        body: BlocBuilder<TenderDetailBloc, TenderDetailState>(
          builder: (context, state) {
            if (state is TenderDetailError) {
              return Center(
                child: Text(state.error),
              );
            } else if (state is TenderDetailLoaded) {
              var tenderDetailData = state.response.data!;
              return Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.p10, vertical: AppPadding.p16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            tenderDetailData.product.toString(),
                            style: Theme.of(context).textTheme.headline1,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p10,
                                vertical: AppPadding.p8),
                            decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius:
                                    BorderRadius.circular(BoxRad.br5)),
                            child: Text(
                              tenderDetailData.status.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: BoxSize.s5,
                      ),
                      Text(
                        DateFormat('MMMM dd, yyyy kk:mm a')
                            .format(tenderDetailData.liveStartDate!),
                        style: Theme.of(context)
                            .textTheme
                            .subtitle1!
                            .copyWith(color: ColorManager.blackColor),
                      ),
                      const SizedBox(
                        height: BoxSize.s5,
                      ),
                      Text(
                        tenderDetailData.tenderCode.toString(),
                        style: Theme.of(context).textTheme.subtitle2!.copyWith(
                            color: ColorManager.blackColor,
                            fontSize: MeroFontSize.s13),
                      ),
                      const SizedBox(
                        height: BoxSize.s20,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                            tenderDetailData.tenderMaterials!.length, (index) {
                          var product =
                              tenderDetailData.tenderMaterials![index];
                          return customRow(
                              context,
                              product.materialName.toString(),
                              product.quantity.toString());
                        }),
                      ),

                      // customRow(context, "iphone Cover", "NPR 5000"),
                      // customRow(context, "iphone Char", "NPR 5300"),
                      const SizedBox(
                        height: BoxSize.s5,
                      ),
                      customContainer(
                          context,
                          tenderDetailData.location.toString(),
                          tenderDetailData.dateOfExecution!),
                      customContainer1(context, tenderDetailData.price!,
                          tenderDetailData.registrationTill!),
                      const SizedBox(
                        height: BoxSize.s5,
                      ),
                      customTile(context, "Eligibility Criteria",
                          tenderDetailData.eligibilityCriteria.toString()),
                      customTile(context, "Quality Request",
                          tenderDetailData.qualityRequest.toString()),
                      customTile(context, "Performance Request",
                          tenderDetailData.performanceRequest.toString()),
                      customTile(context, "Additional Request",
                          tenderDetailData.additionalRequest.toString()),
                    ],
                  ),
                ),
              );
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ));
  }

  customTile(BuildContext context, String text, String children) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(BoxRad.br5)),
              child: ExpansionTile(
                childrenPadding:
                    const EdgeInsets.symmetric(horizontal: AppPadding.p14),
                expandedAlignment: Alignment.topLeft,
                title: Text(
                  text,
                  style: Theme.of(context)
                      .textTheme
                      .subtitle1!
                      .copyWith(color: ColorManager.blackColor),
                ),
                children: [
                  Text(children),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ))),
    );
  }

  customContainer(BuildContext context, String location, DateTime doe) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 160,
            padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p10, vertical: AppPadding.p8),
            decoration: BoxDecoration(
                border: Border.all(color: ColorManager.lightGrey, width: 1),
                borderRadius: BorderRadius.circular(BoxRad.br5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  location.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .subtitle1!
                      .copyWith(color: ColorManager.blackColor),
                ),
                Text("Location", style: Theme.of(context).textTheme.subtitle1),
              ],
            ),
          ),
          Container(
            width: 160,
            padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p14, vertical: AppPadding.p5),
            decoration: BoxDecoration(
                border: Border.all(color: ColorManager.lightGrey, width: 1),
                borderRadius: BorderRadius.circular(BoxRad.br5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('MMMM dd, yyyy').format(doe),
                  style: Theme.of(context)
                      .textTheme
                      .subtitle1!
                      .copyWith(color: ColorManager.blackColor),
                ),
                Text("Date of execution",
                    style: Theme.of(context).textTheme.subtitle1),
              ],
            ),
          ),
        ],
      ),
    );
  }

  customContainer1(BuildContext context, num price, DateTime ru) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 160,
            padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p10, vertical: AppPadding.p8),
            decoration: BoxDecoration(
                border: Border.all(color: ColorManager.lightGrey, width: 1),
                borderRadius: BorderRadius.circular(BoxRad.br5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('a kk:mm MMMM dd, yyyy').format(ru),
                  style: Theme.of(context)
                      .textTheme
                      .subtitle1!
                      .copyWith(color: ColorManager.blackColor),
                ),
                Text("Registration Open",
                    style: Theme.of(context).textTheme.subtitle1),
              ],
            ),
          ),
          Container(
            width: 160,
            padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p14, vertical: AppPadding.p5),
            decoration: BoxDecoration(
                border: Border.all(color: ColorManager.lightGrey, width: 1),
                borderRadius: BorderRadius.circular(BoxRad.br5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "NPR " + price.toStringAsFixed(0),
                  style: Theme.of(context)
                      .textTheme
                      .subtitle1!
                      .copyWith(color: ColorManager.blackColor),
                ),
                Text("To Register",
                    style: Theme.of(context).textTheme.subtitle1),
              ],
            ),
          ),
        ],
      ),
    );
  }

  customRow(BuildContext context, String text, String text1) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: Theme.of(context)
                .textTheme
                .subtitle1!
                .copyWith(color: ColorManager.blackColor),
          ),
          Text(
            "NPR" + text1,
            style: Theme.of(context)
                .textTheme
                .subtitle1!
                .copyWith(color: ColorManager.blackColor),
          ),
        ],
      ),
    );
  }

  getTenderDetail(context) {
    BlocProvider.of<TenderDetailBloc>(context)
        .add(GetTenderDetail(tenderId: widget.tenderId));
  }
}
