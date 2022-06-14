import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/cubit/theme/theme_cubit.dart';
import 'package:mero_bolee_final/presentationLayer/screen/auth/login_screen.dart';
import 'package:mero_bolee_final/presentationLayer/screen/detail_screen.dart';
import 'package:mero_bolee_final/presentationLayer/screen/main_screen.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/mero_providers.dart';
import 'package:mero_bolee_final/utils/storage_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserPreferences.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MeroProviders(
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: state.theme,
              home: UserPreferences.getUserId() == null
                  ? const LoginScreen()
                  : const MainScreen());
        },
      ),
    );
  }
}
