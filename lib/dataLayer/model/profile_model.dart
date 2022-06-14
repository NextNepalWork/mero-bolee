import 'package:flutter/material.dart';

class ProfileModel {
  final String? title;
  final String? subTitle;
  final IconData? leading;
  final Widget? trailing;
  ProfileModel({
    this.title,
    this.subTitle,
    this.leading,
    this.trailing,
  });
}

final profileModel = <ProfileModel>[
  ProfileModel(
      title: "My Account",
      leading: Icons.person,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Edit your account details"),
  ProfileModel(
      title: "Change Password",
      leading: Icons.lock,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Change your account password"),
  ProfileModel(
      title: "Dark Mode",
      leading: Icons.dark_mode,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Enable dark mode"),
  ProfileModel(
      title: "Logout",
      leading: Icons.logout,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Logout for the app")
];
final settingModel = <ProfileModel>[
  ProfileModel(
      title: "Terms & Conditions",
      leading: Icons.help,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Application terms & conditions"),
  ProfileModel(
      title: "Privacy Policy",
      leading: Icons.privacy_tip,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Application privacy policy"),
  ProfileModel(
      title: "Share App",
      leading: Icons.share,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Share this application"),
  ProfileModel(
      title: "Rate App",
      leading: Icons.star_rate_rounded,
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),
      subTitle: "Rate application"),
];
