import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/cubit/bidderNavigation/bidder_navigation_cubit.dart';
import 'package:mero_bolee_final/dataLayer/model/bottom_bar_model.dart';
import 'package:mero_bolee_final/presentationLayer/pages/bnbPage/supplierPage/supplier_page.dart';
import 'package:mero_bolee_final/presentationLayer/screen/profile_screen.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/mero_drawer.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:mero_bolee_final/businessLayer/cubit/navigation/navigation_cubit.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          ImageAssets.appLogo,
          height: 45,
        ),
        actions: [
          const Icon(
            Icons.search,
            size: 30,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProfileScreen()));
            },
            child: Container(
              width: 40,
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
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
          ),
        ],
      ),
      drawer: const MeroDrawer(),
      body: UserPreferences.getRole() == "Bid Inviter"
          ? BlocBuilder<BidderNavigationCubit, BidderNavigationState>(
              builder: (context, state) {
                return switchWidget1(state);
              },
            )
          : BlocBuilder<NavigationCubit, NavigationState>(
              builder: (context, state) {
                return switchWidget(state);
              },
            ),
      bottomNavigationBar: UserPreferences.getRole() == "Bid Inviter"
          ? BlocBuilder<BidderNavigationCubit, BidderNavigationState>(
              builder: (context, state) {
                return Container(
                  color: ColorManager.white,
                  child: SalomonBottomBar(
                      unselectedItemColor: ColorManager.lightGrey,
                      onTap: (index) {
                        switchIndex1(index);
                      },
                      currentIndex: state.index,
                      items: bottomBarItemList1
                          .map(
                            (item) => SalomonBottomBarItem(
                                icon: Icon(item.icon),
                                title: Text(item.title.toString())),
                          )
                          .toList()),
                );
              },
            )
          : BlocBuilder<NavigationCubit, NavigationState>(
              builder: (context, state) {
                return Container(
                  color: ColorManager.white,
                  child: SalomonBottomBar(
                      unselectedItemColor: ColorManager.lightGrey,
                      onTap: (index) {
                        switchIndex(index);
                      },
                      currentIndex: state.index,
                      items: bottomBarItemList
                          .map(
                            (item) => SalomonBottomBarItem(
                                icon: Icon(item.icon),
                                title: Text(item.title.toString())),
                          )
                          .toList()),
                );
              },
            ),
    );
  }

  switchIndex(int index) {
    switch (index) {
      case 0:
        return BlocProvider.of<NavigationCubit>(context)
            .getNavBarItem(NavbarItem.home);
      case 1:
        return BlocProvider.of<NavigationCubit>(context)
            .getNavBarItem(NavbarItem.marketPlace);
      case 2:
        return BlocProvider.of<NavigationCubit>(context)
            .getNavBarItem(NavbarItem.bid);
      case 3:
        return BlocProvider.of<NavigationCubit>(context)
            .getNavBarItem(NavbarItem.email);

      default:
    }
  }

  switchIndex1(int index) {
    switch (index) {
      case 0:
        return BlocProvider.of<BidderNavigationCubit>(context)
            .getNavBarItem1(NavbarItem1.home);
      case 1:
        return BlocProvider.of<BidderNavigationCubit>(context)
            .getNavBarItem1(NavbarItem1.marketPlace);
      case 2:
        return BlocProvider.of<BidderNavigationCubit>(context)
            .getNavBarItem1(NavbarItem1.inviteBid);
      case 3:
        return BlocProvider.of<BidderNavigationCubit>(context)
            .getNavBarItem1(NavbarItem1.bid);
      case 4:
        return BlocProvider.of<BidderNavigationCubit>(context)
            .getNavBarItem1(NavbarItem1.email);

      default:
    }
  }

  switchWidget(NavigationState state) {
    switch (state.navbarItem) {
      case NavbarItem.home:
        return const SupplierHome();
      case NavbarItem.marketPlace:
        return const SupplierMarketPlace();

      case NavbarItem.bid:
        return const SupplierBid();
      case NavbarItem.email:
        return const SupplierEmail();
      default:
    }
  }

  switchWidget1(BidderNavigationState state) {
    switch (state.navbarItem) {
      case NavbarItem1.home:
        return const SupplierHome();
      case NavbarItem1.marketPlace:
        return const SupplierMarketPlace();
      case NavbarItem1.inviteBid:
        return const SupplierBid();

      case NavbarItem1.bid:
        return const SupplierBid();
      case NavbarItem1.email:
        return const SupplierEmail();
      default:
    }
  }
}
