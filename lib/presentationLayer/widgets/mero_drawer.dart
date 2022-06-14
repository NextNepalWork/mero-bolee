import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/document/document_bloc.dart';
import 'package:mero_bolee_final/dataLayer/model/drawer_model.dart';
import 'package:mero_bolee_final/dataLayer/repo/document_repo.dart';
import 'package:mero_bolee_final/presentationLayer/screen/live_bidding.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/my_document.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class MeroDrawer extends StatefulWidget {
  const MeroDrawer({Key? key}) : super(key: key);

  @override
  State<MeroDrawer> createState() => _MeroDrawerState();
}

class _MeroDrawerState extends State<MeroDrawer> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: 240,
        child: Drawer(
          child: Column(
            children: [
              SizedBox(
                  child: Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(BoxRad.br10),
                        color: ColorManager.primaryBlue),
                    child: Center(
                      child: Text(
                        "A",
                        style: Theme.of(context)
                            .textTheme
                            .headline2!
                            .copyWith(color: ColorManager.white),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Mero Bolee",
                        style: Theme.of(context).textTheme.headline1,
                      ),
                      Text(
                        "mero@gmail.com",
                        style: Theme.of(context).textTheme.subtitle1,
                      ),
                    ],
                  )
                ],
              )),
              const Divider(),
              Column(
                children: List.generate(drawerDataList.length, (index) {
                  var drawerData = drawerDataList[index];
                  return index == 3
                      ? Theme(
                          data: Theme.of(context)
                              .copyWith(dividerColor: Colors.transparent),
                          child: ListTileTheme(
                            horizontalTitleGap: 5.0,
                            child: ExpansionTile(
                              childrenPadding: EdgeInsets.zero,
                              leading: Icon(drawerData.icon),
                              title: Text(
                                drawerData.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .headline2!
                                    .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: ColorManager.blackColor),
                              ),
                              children: [
                                children(context, "Upcoming Bids"),
                                children(context, "Watchlist"),
                                children(context, "History"),
                              ],
                            ),
                          ),
                        )
                      : ListTile(
                          onTap: () {
                            if (index == 4) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => BlocProvider(
                                            create: (context) => DocumentBloc(
                                                RealDocumentRepo()),
                                            child: const MyDocument(),
                                          )));
                            } else {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const LiveBiddingScreen(),
                                  ));
                            }
                          },
                          horizontalTitleGap: 5.0,
                          leading: Icon(drawerData.icon),
                          title: Text(drawerData.title),
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding children(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 60, bottom: 10),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          text,
          style: Theme.of(context).textTheme.headline2!.copyWith(
              fontWeight: FontWeight.w500, color: ColorManager.blackColor),
        ),
      ),
    );
  }
}
