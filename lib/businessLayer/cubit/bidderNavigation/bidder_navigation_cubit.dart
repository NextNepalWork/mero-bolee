import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'bidder_navigation_state.dart';

class BidderNavigationCubit extends Cubit<BidderNavigationState> {
  BidderNavigationCubit()
      : super(const BidderNavigationState(NavbarItem1.home, 0));

  void getNavBarItem1(NavbarItem1 navbarItem) {
    switch (navbarItem) {
      case NavbarItem1.home:
        emit(const BidderNavigationState(NavbarItem1.home, 0));
        break;
      case NavbarItem1.marketPlace:
        emit(const BidderNavigationState(NavbarItem1.marketPlace, 1));
        break;
      case NavbarItem1.inviteBid:
        emit(const BidderNavigationState(NavbarItem1.inviteBid, 2));
        break;

      case NavbarItem1.bid:
        emit(const BidderNavigationState(NavbarItem1.bid, 3));
        break;
      case NavbarItem1.email:
        emit(const BidderNavigationState(NavbarItem1.email, 4));
        break;
    }
  }
}
