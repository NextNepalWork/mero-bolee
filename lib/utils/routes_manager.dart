// import 'package:flutter/material.dart';
// import 'package:sewa_digital/constant/string_manager.dart';
// import 'package:sewa_digital/presentation/screen/home_screen.dart';
// import 'package:sewa_digital/presentation/screen/login_screen.dart';
// import 'package:sewa_digital/presentation/screen/register_screen.dart';
// import 'package:sewa_digital/presentation/screen/splash_screen.dart';

// class Routes {
//   static const String splashRoute = "/";
//   static const String onBoardingRoute = "/onBoarding";
//   static const String loginRoute = "/login";
//   static const String registerRoute = "/register";
//   static const String forgotPasswordRoute = "/forgotPassword";
//   static const String mainRoute = "/main";
// }

// class RouteGenerator {
//   static Route<dynamic> getRoute(RouteSettings routeSettings) {
//     switch (routeSettings.name) {
//       case Routes.splashRoute:
//         return MaterialPageRoute(builder: (_) => const SplashScreen());
//       case Routes.loginRoute:
//         return MaterialPageRoute(builder: (_) => const LoginScreen());
//       case Routes.registerRoute:
//         return MaterialPageRoute(builder: (_) => const RegisterScreen());
//       case Routes.mainRoute:
//         return MaterialPageRoute(builder: (_) => const HomeScreen());
//       default:
//         return unDefinedRoute();
//     }
//   }

//   static Route<dynamic> unDefinedRoute() {
//     return MaterialPageRoute(
//       builder: (_) => Scaffold(
//         appBar: AppBar(
//           title: const Text(AppStrings.noRouteFound),
//         ),
//         body: const Text(AppStrings.noRouteFound),
//       ),
//     );
//   }
// }
