import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';

class DrawerModel {
  final IconData icon;
  final String title;
  DrawerModel({
    required this.icon,
    required this.title,
  });
}

List<DrawerModel> drawerDataList = [
  DrawerModel(icon: CupertinoIcons.home, title: "Home"),
  DrawerModel(icon: CupertinoIcons.profile_circled, title: "Profile"),
  DrawerModel(icon: CupertinoIcons.info, title: "About Us"),
  DrawerModel(icon: CupertinoIcons.hammer, title: "My Bids"),
  DrawerModel(icon: CupertinoIcons.doc_text_fill, title: "My Document"),
  DrawerModel(icon: CupertinoIcons.headphones, title: "Support"),
  DrawerModel(icon: CupertinoIcons.settings, title: "Setting"),
];
