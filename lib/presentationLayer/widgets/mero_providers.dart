import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/profile/profile_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/tenderDetail/tender_detail_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/watchlist/watchlist_bloc.dart';
import 'package:mero_bolee_final/businessLayer/cubit/bidderNavigation/bidder_navigation_cubit.dart';

import 'package:mero_bolee_final/businessLayer/cubit/navigation/navigation_cubit.dart';
import 'package:mero_bolee_final/businessLayer/cubit/theme/theme_cubit.dart';
import 'package:mero_bolee_final/businessLayer/blocs/auth/auth_bloc.dart';
import 'package:mero_bolee_final/dataLayer/repo/auth_repo.dart';
import 'package:mero_bolee_final/dataLayer/repo/marketplace_repo.dart';
import 'package:mero_bolee_final/dataLayer/repo/profile_repo.dart';
import 'package:mero_bolee_final/dataLayer/repo/tender_repo.dart';

class MeroProviders extends StatelessWidget {
  final Widget child;
  const MeroProviders({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => WatchListBloc(RealMarketPlaceRepo()),
        ),
        BlocProvider(
          create: (context) => TenderDetailBloc(RealTenderRepo()),
        ),
        BlocProvider(
          create: (context) => ProfileBloc(RealProfileRepo()),
        ),
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => NavigationCubit()),
        BlocProvider(create: (context) => BidderNavigationCubit()),
        BlocProvider(
          create: (context) => AuthBloc(RealAuthRepo()),
        )
      ],
      child: child,
    );
  }
}
