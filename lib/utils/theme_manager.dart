import 'package:flutter/material.dart';
import 'package:mero_bolee_final/utils/constants.dart';

enum AppTheme {
  lightAppTheme,
  darkAppTheme,
}

final meroThemeData = {
  AppTheme.darkAppTheme: ThemeData(
      brightness: Brightness.light,
      primaryColor: ColorManager.primaryBlue,
      scaffoldBackgroundColor: ColorManager.creamColor,
      appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: ColorManager.white,
          centerTitle: true,
          iconTheme: IconThemeData(color: ColorManager.blackColor),
          titleTextStyle: getRegularStyle(
                  color: ColorManager.blackColor, fontSize: MeroFontSize.s16)
              .copyWith(fontWeight: FontWeight.w600)),
      textTheme: TextTheme(
        headline1: getBoldStyle(
            color: ColorManager.blackColor, fontSize: MeroFontSize.s16),
        subtitle1: getMediumStyle(
            color: ColorManager.lightGrey, fontSize: MeroFontSize.s14),
        headline2: getSemiBoldStyle(
            color: ColorManager.blackColor, fontSize: MeroFontSize.s14),
        headline3: getSemiBoldStyle(
            color: ColorManager.blackColor, fontSize: MeroFontSize.s13),
        subtitle2: getMediumStyle(
            color: ColorManager.lightGrey, fontSize: MeroFontSize.s10),
      ),
      tabBarTheme: TabBarTheme(
        labelColor: ColorManager.blackColor,
        labelStyle: getBoldStyle(
          color: ColorManager.blackColor,
          fontSize: MeroFontSize.s14,
        ),
        unselectedLabelColor: ColorManager.lightGrey,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      inputDecorationTheme: InputDecorationTheme(
          alignLabelWithHint: true,
          constraints: const BoxConstraints(minHeight: 45, maxHeight: 55),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10),
              borderSide: BorderSide.none),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10),
              borderSide: BorderSide.none),
          fillColor: ColorManager.white,
          filled: true),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            primary: ColorManager.primaryBlue,
            minimumSize: const Size(200, 46),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(BoxRad.br10))),
      )),
  AppTheme.lightAppTheme: ThemeData(brightness: Brightness.dark)
};
