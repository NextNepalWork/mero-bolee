import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mero_bolee_final/businessLayer/blocs/profile/profile_bloc.dart';
import 'package:mero_bolee_final/dataLayer/response/profile_response.dart';
import 'package:mero_bolee_final/presentationLayer/widgets/loading_effect.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class EditAccount extends StatefulWidget {
  const EditAccount({Key? key}) : super(key: key);

  @override
  State<EditAccount> createState() => _EditAccountState();
}

class _EditAccountState extends State<EditAccount> {
  @override
  void initState() {
    getProfile(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Account"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p8, vertical: AppPadding.p10),
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileError) {
              return Center(
                child: Text(state.message),
              );
            } else if (state is ProfileLoaded) {
              return state.response.data == null
                  ? const SizedBox()
                  : Column(
                      children: [
                        profileDetail(context, state.response.data!),
                        const SizedBox(
                          height: BoxSize.s10,
                        ),
                        companyDetail(
                            context, state.response.data!.userCompanies![0])
                      ],
                    );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    height: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.black.withOpacity(0.04)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            LoadingEffect(
                                child: Container(
                              height: 10,
                              width: 90,
                              color: Colors.white,
                            )),
                            LoadingEffect(
                                child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white),
                            )),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        customRow(),
                        customRow(),
                        customRow(),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    height: 260,
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.black.withOpacity(0.04)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            LoadingEffect(
                                child: Container(
                              height: 10,
                              width: 90,
                              color: Colors.white,
                            )),
                            LoadingEffect(
                                child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white),
                            )),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                        customRow(),
                      ],
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Row customRow() {
    return Row(
      children: [
        LoadingEffect(
            child: Container(
          height: 10,
          width: 100,
          color: Colors.white,
        )),
        const SizedBox(
          width: 40,
        ),
        LoadingEffect(
            child: Container(
          height: 10,
          width: 140,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8), color: Colors.white),
        )),
      ],
    );
  }

  profileDetail(BuildContext context, ProfileDataResponse profileData) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BoxRad.br10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  " Profile",
                  style: Theme.of(context).textTheme.headline1,
                ),
                Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(BoxRad.br10),
                        color: ColorManager.creamColor),
                    child: const Padding(
                      padding: EdgeInsets.all(AppPadding.p5),
                      child: Icon(
                        Icons.edit,
                        size: 18,
                      ),
                    ))
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: AppMargin.m10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(BoxRad.br8),
                  color: ColorManager.creamColor),
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p10),
                child: Row(
                  children: [
                    Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            titleText(),
                            titleText(title: "Email"),
                            titleText(title: "Designation"),
                          ],
                        )),
                    Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            subtitleText(
                                subTitle: profileData.firstName.toString() +
                                    " " +
                                    profileData.lastName.toString()),
                            subtitleText(
                                subTitle: profileData.email.toString()),
                            subtitleText(subTitle: profileData.designation)
                          ],
                        ))
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  companyDetail(BuildContext context, UserCompaniesResponse companyDetail) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BoxRad.br10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  " Company Detail",
                  style: Theme.of(context).textTheme.headline1,
                ),
                Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(BoxRad.br10),
                        color: ColorManager.creamColor),
                    child: const Padding(
                      padding: EdgeInsets.all(AppPadding.p5),
                      child: Icon(
                        Icons.edit,
                        size: 18,
                      ),
                    ))
              ],
            ),
            Container(
              margin: const EdgeInsets.only(top: AppMargin.m10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(BoxRad.br8),
                  color: ColorManager.creamColor),
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p10),
                child: Row(
                  children: [
                    Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            titleText(title: "Name"),
                            titleText(title: "Country"),
                            titleText(title: "Province"),
                            titleText(title: "City"),
                            titleText(title: "Address"),
                            titleText(title: "Zip"),
                            titleText(title: "Email"),
                            titleText(title: "Phone Number"),
                            titleText(title: "Registered Date"),
                          ],
                        )),
                    Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            subtitleText(
                                subTitle: companyDetail.name.toString()),
                            subtitleText(
                                subTitle: companyDetail.country.toString()),
                            subtitleText(
                                subTitle: companyDetail.province.toString()),
                            subtitleText(
                                subTitle: companyDetail.city.toString()),
                            subtitleText(
                                subTitle: companyDetail.address1.toString()),
                            subtitleText(
                                subTitle: companyDetail.zip.toString()),
                            subtitleText(
                                subTitle: companyDetail.email.toString()),
                            subtitleText(
                                subTitle: companyDetail.phoneNumber.toString()),
                            subtitleText(
                                subTitle: DateFormat('yyyy-MM-dd – kk:mm')
                                    .format(companyDetail.registeredDate!)),
                          ],
                        ))
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  subtitleText({String? subTitle}) => Padding(
        padding: const EdgeInsets.all(3.0),
        child: Text(
          subTitle ?? "Julius Rome",
          style: Theme.of(context).textTheme.subtitle1,
        ),
      );

  titleText({String? title}) => Padding(
        padding: const EdgeInsets.all(3.0),
        child: Text(
          title ?? "Full Name",
          style: Theme.of(context).textTheme.headline2,
        ),
      );

  getProfile(context) {
    BlocProvider.of<ProfileBloc>(context).add(GetProfile());
  }
}
