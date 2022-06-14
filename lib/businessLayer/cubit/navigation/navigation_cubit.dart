import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(const NavigationState(NavbarItem.home, 0));

  void getNavBarItem(NavbarItem navbarItem) {
    switch (navbarItem) {
      case NavbarItem.home:
        emit(const NavigationState(NavbarItem.home, 0));
        break;
      case NavbarItem.marketPlace:
        emit(const NavigationState(NavbarItem.marketPlace, 1));
        break;
      case NavbarItem.bid:
        emit(const NavigationState(NavbarItem.bid, 2));
        break;
      case NavbarItem.email:
        emit(const NavigationState(NavbarItem.email, 3));
        break;
    }
  }
}
