import 'package:flutter/material.dart';
import 'package:mero_bolee_final/utils/assets_manager.dart';

class AppLogo extends StatelessWidget {
  final double? height;
  const AppLogo({Key? key, this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      ImageAssets.appLogo,
      height: height ?? 85,
    );
  }
}
