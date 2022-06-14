import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/draft/draft_bloc.dart';
import 'package:mero_bolee_final/businessLayer/outbox/outbox_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/email_repo.dart';
import 'package:mero_bolee_final/presentationLayer/pages/emailPage/compose_email.dart';
import 'package:mero_bolee_final/presentationLayer/pages/emailPage/draft.dart';
import 'package:mero_bolee_final/presentationLayer/pages/emailPage/outbox.dart';
import 'package:mero_bolee_final/presentationLayer/pages/homePage/email_card.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class SupplierEmail extends StatefulWidget {
  const SupplierEmail({Key? key}) : super(key: key);

  @override
  State<SupplierEmail> createState() => _SupplierEmailState();
}

class _SupplierEmailState extends State<SupplierEmail>
    with TickerProviderStateMixin {
  TabController? _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                    isScrollable: true,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 13.0),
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
                        text: "All chats",
                      ),
                      Tab(
                        text: "Sent",
                      ),
                      Tab(
                        text: "Draft",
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
                        create: (context) => OutboxBloc(RealEmailRepo()),
                        child: const Outbox()),
                    //EmailCard(),
                    BlocProvider(
                        create: (context) => OutboxBloc(RealEmailRepo()),
                        child: const Outbox()),
                    BlocProvider(
                        create: (context) => DraftBloc(RealEmailRepo()),
                        child: const Draft()),
                    // EmailCard()
                  ],
                ))
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.primaryBlue,
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const ComposeEmail()));
        },
        child: const Icon(
          Icons.attach_email,
        ),
      ),
    );
  }
}
