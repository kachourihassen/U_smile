import 'package:flutter/material.dart';
import 'package:usmile/core/colors/app_const.dart';

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.blueGrey,
  colorScheme: ColorScheme.dark(
      //app background color
      background: const Color(0xff162034),
      primary: const Color.fromRGBO(66, 66, 66, 1),
      secondary: Colors.grey.shade700,
      inversePrimary: Colors.grey.shade300,
      tertiary: const Color(0xffFFFFFF).withOpacity(.75)),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white, fontFamily: "Montserrat"),
    bodyMedium: TextStyle(color: AppConst.green, fontFamily: "Montserrat"),
    bodySmall: TextStyle(color: Colors.white, fontFamily: "Montserrat"),
    displaySmall: TextStyle(color: Color(0xFFFF9D00), fontFamily: "Montserrat"),
    titleSmall: TextStyle(color: Color(0xFFDBFF79), fontFamily: "Montserrat"),
  ),

  tabBarTheme: TabBarThemeData(
    indicator: BoxDecoration(
      borderRadius: BorderRadius.circular(25.0),
      color: const Color(0xFFE2DBFF),
    ),
    labelColor: Colors.black,
    unselectedLabelColor: Colors.white,
  ),

  // textTheme: ThemeData.dark().textTheme.apply(

  //     bodyColor: Colors.grey[300],
  //     displayColor: Colors.white,
  //     fontFamily: "Montserrat"),
);
final tabbarContainerDark = BoxDecoration(
  color: const Color(0xFF4E4E4E).withOpacity(0.28),
  borderRadius: BorderRadius.circular(25.0),
  border: Border.all(
    color: const Color(0xFFD3CAFB).withOpacity(0.28),
    width: 2.6,
  ),
);
// TextStyle customTextSpanStyle = const TextStyle(color: Colors.white, fontSize: 12);
