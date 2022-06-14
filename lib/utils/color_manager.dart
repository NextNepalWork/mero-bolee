import 'package:flutter/material.dart';

class ColorManager {
  static Color creamColor = HexColor.fromHex("#EEF0F8");
  static Color primaryBlue = HexColor.fromHex("#204988");
  static Color blackColor = HexColor.fromHex("#212121");
  static Color redColor = HexColor.fromHex("#DF0303");
  static Color lightGrey = HexColor.fromHex("#b9b4c1");
  static Color bottomBarColor = HexColor.fromHex("#E5E5E5");
  static Color creamColor1 = HexColor.fromHex("#eaebf4");
  static Color decorationColor = HexColor.fromHex("#e0edfd");
  static Color decorationColor1 = HexColor.fromHex("#ffdee5");
  static Color decorationColor2 = HexColor.fromHex("#d1fdf0");

  static Color white = Colors.white;
}

extension HexColor on Color {
  static Color fromHex(String hexColorString) {
    hexColorString = hexColorString.replaceAll("#", "");
    if (hexColorString.length == 6) {
      hexColorString = "FF" + hexColorString;
    }
    return Color(int.parse(hexColorString, radix: 16));
  }
}
