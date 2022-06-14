import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomBarModel {
  final IconData? icon;
  final String? title;
  BottomBarModel(this.icon, this.title);
}

final bottomBarItemList = <BottomBarModel>[
  BottomBarModel(Icons.home, "Home"),
  BottomBarModel(Icons.store, "MarketPlace"),
  BottomBarModel(CupertinoIcons.hammer_fill, "My Bids"),
  BottomBarModel(Icons.email, "Email")
];
final bottomBarItemList1 = <BottomBarModel>[
  BottomBarModel(Icons.home, "Home"),
  BottomBarModel(Icons.store, "MarketPlace"),
  BottomBarModel(CupertinoIcons.hammer_fill, "Invite Bid"),
  BottomBarModel(CupertinoIcons.hammer_fill, "My Bids"),
  BottomBarModel(Icons.email, "Email")
];
final documentList = <BottomBarModel>[
  BottomBarModel(Icons.upload_file, "Citizenship-Front"),
  BottomBarModel(Icons.upload_file, "Citizenship-Back"),
  BottomBarModel(Icons.upload_file, "Tax Clearance"),
  BottomBarModel(Icons.upload_file, "PAN/VAT Registration"),
  BottomBarModel(Icons.upload_file, "Bank Voucher"),
  BottomBarModel(Icons.upload_file, "Upload Other Document")
];
