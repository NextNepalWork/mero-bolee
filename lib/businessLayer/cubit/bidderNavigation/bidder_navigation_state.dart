part of 'bidder_navigation_cubit.dart';

enum NavbarItem1 { home, marketPlace, inviteBid, bid, email }

class BidderNavigationState extends Equatable {
  final NavbarItem1 navbarItem;

  final int index;

  const BidderNavigationState(
    this.navbarItem,
    this.index,
  );

  @override
  List<Object> get props => [navbarItem, index];
}
