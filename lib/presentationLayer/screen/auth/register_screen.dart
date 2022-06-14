import 'package:flutter/material.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/app_logo.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: BoxSize.s16),
              const AppLogo(
                height: 60,
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: BoxSize.s10),
                  Text(
                    "Create a Supplier Account",
                    style: Theme.of(context).textTheme.headline1,
                  ),
                  const SizedBox(height: BoxSize.s5),
                  Text(
                    "Sign up now to get started with an account",
                    style: Theme.of(context).textTheme.subtitle1!.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                  const SizedBox(height: BoxSize.s16),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    CustomTextFormField(
                      labelText: "Full Name",
                    ),
                    SizedBox(
                      height: BoxSize.s10,
                    ),
                    CustomTextFormField(
                      labelText: "Email Address",
                    ),
                    SizedBox(
                      height: BoxSize.s10,
                    ),
                    CustomTextFormField(
                      labelText: "Password",
                    ),
                    SizedBox(
                      height: BoxSize.s10,
                    ),
                    CustomTextFormField(
                      labelText: "Confirm Password",
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      height: BoxSize.s16,
                    ),
                    Text(
                      " Company Details",
                      style: Theme.of(context).textTheme.headline2,
                    ),
                    const SizedBox(
                      height: BoxSize.s14,
                    ),
                    const CustomTextFormField(
                      labelText: "Company Name",
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                    const CustomTextFormField(
                      labelText: "Address",
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                    const CustomTextFormField(
                      labelText: "City",
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                    const CustomTextFormField(
                      labelText: "Country",
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                    const CustomTextFormField(
                      labelText: "Zip",
                    ),
                    const SizedBox(
                      height: BoxSize.s10,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.grey,
                    value: false,
                    onChanged: (value) {},
                  ),
                  RichText(
                      text: TextSpan(children: [
                    TextSpan(
                        text: "I have read and agree to the ",
                        style: Theme.of(context)
                            .textTheme
                            .subtitle1!
                            .copyWith(color: Colors.black)),
                    TextSpan(
                        text: "Terms of service",
                        style: Theme.of(context).textTheme.headline2!.copyWith(
                            color: ColorManager.primaryBlue,
                            decoration: TextDecoration.underline)),
                  ])),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
                child: SizedBox(
                  height: 48,
                  width: double.infinity,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4))),
                      onPressed: () {},
                      child: const Text("Get Started")),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              RichText(
                  text: TextSpan(children: [
                TextSpan(
                    text: "Already have an account? ",
                    style: Theme.of(context)
                        .textTheme
                        .subtitle1!
                        .copyWith(color: Colors.black)),
                TextSpan(
                    text: "Login",
                    style: Theme.of(context)
                        .textTheme
                        .headline2!
                        .copyWith(color: ColorManager.primaryBlue)),
              ])),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  final String? labelText;
  const CustomTextFormField({
    this.labelText,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelStyle: Theme.of(context)
            .textTheme
            .subtitle1!
            .copyWith(color: Colors.black, fontSize: MeroFontSize.s12),
        filled: false,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
          ),
        ),
        labelText: labelText,
      ),
    );
  }
}
