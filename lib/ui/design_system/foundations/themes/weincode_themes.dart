import 'package:flutter/material.dart';
import 'package:flutter_performance/ui/design_system/foundations/colors.dart';
import 'package:flutter_performance/ui/design_system/foundations/typo.dart';

final ligthThemeWeincode = ThemeData(
  primaryColor: WeincodeColorsFoundation.primaryColor,
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w700,
      fontSize: WeincodeTypographyFoundation.fontSizeH1,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    displayMedium: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w900,
      fontSize: WeincodeTypographyFoundation.fontSizeH2,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    displaySmall: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH3,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    headlineMedium: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH4,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    headlineSmall: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH5,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    titleLarge: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH6,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
  ),
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: WeincodeColorsFoundation.primaryColorMat,
  ).copyWith(background: WeincodeColorsFoundation.bgGray),
);

final darkThemeWeincode = ThemeData(
  primaryColor: WeincodeColorsFoundation.primaryColor,
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w700,
      fontSize: WeincodeTypographyFoundation.fontSizeH1,
      color: WeincodeColorsFoundation.ligthTextColors,
    ),
    displayMedium: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w900,
      fontSize: WeincodeTypographyFoundation.fontSizeH2,
      color: WeincodeColorsFoundation.ligthTextColors,
    ),
    displaySmall: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH3,
      color: WeincodeColorsFoundation.ligthTextColors,
    ),
    headlineMedium: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH4,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    headlineSmall: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH5,
      color: WeincodeColorsFoundation.darkTextColors,
    ),
    titleLarge: TextStyle(
      fontFamily: WeincodeTypographyFoundation.familyHeadings,
      fontWeight: FontWeight.w400,
      fontSize: WeincodeTypographyFoundation.fontSizeH6,
      color: WeincodeColorsFoundation.ligthTextColors,
    ),
  ),
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: WeincodeColorsFoundation.primaryColorMat,
  ).copyWith(background: WeincodeColorsFoundation.bgDark),
);
