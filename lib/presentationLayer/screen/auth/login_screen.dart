import 'package:flutter/material.dart';

import 'package:mero_bolee_final/presentationLayer/pages/authPage/inviter_login.dart';
import 'package:mero_bolee_final/presentationLayer/pages/authPage/supplier_login.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/app_logo.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE5E5E5),
      body: SafeArea(
        minimum: const EdgeInsets.only(top: 90),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppPadding.p15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppLogo(),
              const SizedBox(
                height: 20,
              ),
              TabBar(
                  indicatorColor: ColorManager.primaryBlue,
                  controller: _tabController,
                  tabs: const [
                    Tab(
                      text: "Supplier Login",
                    ),
                    Tab(
                      text: "Bidder Login",
                    ),
                  ]),
              Expanded(
                  child: TabBarView(
                      controller: _tabController,
                      children: const [SupplierLogin(), InviterLogin()]))
            ],
          ),
        ),
      ),
    );
  }
}
