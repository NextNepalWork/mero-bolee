import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mero_bolee_final/dataLayer/model/profile_model.dart';
import 'package:mero_bolee_final/presentationLayer/pages/profilePage/edit_account.dart';
import 'package:mero_bolee_final/presentationLayer/screen/coming_soon.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p10, vertical: AppPadding.p10),
        child: Column(
          children: [
            profileHeader(context),
            const SizedBox(
              height: BoxSize.s10,
            ),
            profileData(context),
            const SizedBox(
              height: BoxSize.s10,
            ),
            settingData(context)
          ],
        ),
      ),
    );
  }

  profileData(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BoxRad.br10),
      ),
      child: Column(
        children: List.generate(profileModel.length, (index) {
          var profileData = profileModel[index];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () => switchPages(index),
                horizontalTitleGap: 10.0,
                contentPadding: const EdgeInsets.only(left: 13.0),
                leading: Container(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  decoration: BoxDecoration(
                      color: ColorManager.decorationColor,
                      borderRadius: BorderRadius.circular(BoxRad.br8)),
                  child: Icon(
                    profileData.leading,
                    color: ColorManager.primaryBlue,
                  ),
                ),
                title: Text(
                  profileData.title.toString(),
                  style: Theme.of(context).textTheme.headline3,
                ),
                subtitle: Text(
                  profileData.subTitle.toString(),
                  style: Theme.of(context).textTheme.subtitle2,
                ),
                trailing: Padding(
                  padding: const EdgeInsets.only(right: AppPadding.p15),
                  child: index == 2
                      ? Switch(
                          value: true,
                          onChanged: (value) {},
                        )
                      : profileData.trailing,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
                child: index == 3
                    ? const SizedBox()
                    : const Divider(
                        height: 1,
                        thickness: 1,
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  settingData(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BoxRad.br10),
      ),
      child: Column(
        children: List.generate(settingModel.length, (index) {
          var settingData = settingModel[index];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                horizontalTitleGap: 10.0,
                contentPadding: const EdgeInsets.only(left: 13.0),
                leading: Container(
                  padding: const EdgeInsets.all(AppPadding.p8),
                  decoration: BoxDecoration(
                      color: ColorManager.decorationColor,
                      borderRadius: BorderRadius.circular(BoxRad.br8)),
                  child: Icon(
                    settingData.leading,
                    color: ColorManager.primaryBlue,
                  ),
                ),
                title: Text(
                  settingData.title.toString(),
                  style: Theme.of(context).textTheme.headline3,
                ),
                subtitle: Text(
                  settingData.subTitle.toString(),
                  style: Theme.of(context).textTheme.subtitle2,
                ),
                trailing: Padding(
                  padding: const EdgeInsets.only(right: AppPadding.p15),
                  child: settingData.trailing,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
                child: index == 3
                    ? const SizedBox()
                    : const Divider(
                        height: 1,
                        thickness: 1,
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  profileHeader(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppPadding.p8),
          child: Align(
              alignment: Alignment.topRight,
              child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(BoxRad.br10),
                      color: ColorManager.creamColor),
                  child: const Padding(
                    padding: EdgeInsets.all(AppPadding.p5),
                    child: Icon(
                      Icons.edit,
                      size: 18,
                    ),
                  ))),
        ),
        ListTile(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10)),
          contentPadding:
              const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 15.0),
          tileColor: ColorManager.white,
          horizontalTitleGap: 10.0,
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(BoxRad.br8),
            child: Image.asset(
              ImageAssets.profilePicture,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            "Julius Rome",
            style: Theme.of(context).textTheme.headline2,
          ),
          subtitle: Text(
            "juliusrome12345@gmail.com",
            style: Theme.of(context).textTheme.subtitle1,
          ),
        ),
      ],
    );
  }

  switchPages(int index) {
    switch (index) {
      case 0:
        return Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const EditAccount()));

      default:
        return const ComingSoon();
    }
  }
}
