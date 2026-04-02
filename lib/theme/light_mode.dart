import 'package:flutter/material.dart';
import 'package:usmile/core/colors/app_const.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.blueGrey,
  colorScheme: ColorScheme.light(
    background: const Color(0xffF2F2F2),
    primary: Colors.grey.shade200,
    secondary: Colors.grey.shade400,
    inversePrimary: Colors.grey.shade800,
    tertiary: const Color(0xff511DE3).withOpacity(.75),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: AppConst.text, fontFamily: "Montserrat"),
    bodyMedium: TextStyle(color: AppConst.text, fontFamily: "Montserrat"),
    bodySmall: TextStyle(color: AppConst.logintext, fontFamily: "Montserrat"),
    displaySmall: TextStyle(color: Color(0xFFFF9D00), fontFamily: "Montserrat"),
    titleSmall: TextStyle(color: Colors.white, fontFamily: "Montserrat"),
  ),

  tabBarTheme: TabBarThemeData(
    indicator: BoxDecoration(
      borderRadius: BorderRadius.circular(25.0),
      color: AppConst.text,
    ),
    labelColor: Colors.white,
    unselectedLabelColor: AppConst.text,
  ),

  // textTheme: ThemeData.light().textTheme.apply(
  //     bodyColor: Colors.grey[800],
  //     displayColor: Colors.black,
  //     fontFamily: "Montserrat"),
);
final tabbarContainerLight = BoxDecoration(
  color: Color(0x40d3cafb),
  borderRadius: BorderRadius.circular(25.0),
  border: Border.all(
    color: Color(0xB3d3caf),
    width: 2.6,
  ),
);

// TextStyle customTextSpanStyle = const TextStyle(color: Colors.black);
