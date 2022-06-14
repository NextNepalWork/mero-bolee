import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/auth/auth_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/formValidation/form_validation.dart';
import 'package:mero_bolee_final/presentationLayer/screen/auth/register_screen.dart';
import 'package:mero_bolee_final/presentationLayer/screen/main_screen.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/custom_text.dart';
import 'package:mero_bolee_final/utils/constants.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class InviterLogin extends StatefulWidget {
  const InviterLogin({Key? key}) : super(key: key);

  @override
  State<InviterLogin> createState() => _InviterLoginState();
}

class _InviterLoginState extends State<InviterLogin> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  @override
  void dispose() {
    _email.clear();
    _password.clear();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: BoxSize.s20 + BoxSize.s10,
            ),
            const CustomText(
              text: "bidder",
            ),
            const SizedBox(
              height: BoxSize.s20 + BoxSize.s10,
            ),
            StreamBuilder<String>(
                stream: formValidation.email,
                builder: (context, snapshot) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        style: Theme.of(context)
                            .textTheme
                            .subtitle1!
                            .copyWith(color: Colors.black),
                        controller: _email,
                        onChanged: formValidation.changeEmail,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.only(top: 13),
                            prefixIcon: Icon(
                              Icons.email,
                              color: ColorManager.lightGrey,
                            ),
                            hintText: "Email Address"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          snapshot.error.toString() == 'null'
                              ? ''
                              : snapshot.error.toString(),
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2!
                              .copyWith(color: ColorManager.redColor),
                        ),
                      )
                    ],
                  );
                }),
            StreamBuilder<String>(
                stream: formValidation.password,
                builder: (context, snapshot) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        style: Theme.of(context)
                            .textTheme
                            .subtitle1!
                            .copyWith(color: Colors.black),
                        controller: _password,
                        onChanged: formValidation.changePassword,
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.only(top: 13),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: ColorManager.lightGrey,
                            ),
                            hintText: "Password"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          snapshot.error.toString() == 'null'
                              ? ''
                              : snapshot.error.toString(),
                          style: Theme.of(context)
                              .textTheme
                              .subtitle2!
                              .copyWith(color: ColorManager.redColor),
                        ),
                      )
                    ],
                  );
                }),
            Align(
              alignment: Alignment.topRight,
              child: Text(
                "Forgot Password?  ",
                style: Theme.of(context).textTheme.headline2,
              ),
            ),
            const SizedBox(
              height: BoxSize.s14,
            ),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) async {
                if (state is Authenticated) {
                  await UserPreferences.setUserId(state.authResponse.id ?? 0);
                  await UserPreferences.setToken(
                      state.authResponse.jwtToken ?? '');
                  await UserPreferences.setRole(state.authResponse.role ?? '');
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const MainScreen()),
                      (route) => false);
                }
              },
              builder: (context, state) {
                return state is AuthLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.primaryBlue,
                        ),
                      )
                    : StreamBuilder(
                        stream: formValidation.submitValid,
                        builder: (context, snapshot) {
                          return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                  onPressed: snapshot.hasError
                                      ? null
                                      : () {
                                          if (_email.text.isNotEmpty &&
                                              _password.text.isNotEmpty) {
                                            BlocProvider.of<AuthBloc>(context)
                                                .add(PerformBidderLogin(
                                                    _email.text.trim(),
                                                    _password.text.trim()));
                                          }
                                        },
                                  child: const Text(AppStrings.login)));
                        });
              },
            ),
            const SizedBox(
              height: BoxSize.s14,
            ),
            Center(
              child: RichText(
                  text: TextSpan(children: [
                TextSpan(
                    text: "New User?",
                    style: Theme.of(context)
                        .textTheme
                        .headline2!
                        .copyWith(color: ColorManager.lightGrey)),
                TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ));
                      },
                    text: " Create Account",
                    style: Theme.of(context).textTheme.headline2),
              ])),
            )
          ],
        ),
      ),
    );
  }
}
